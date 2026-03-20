import { Router } from "express";
import { db, pool } from "../db/index.js";
import { notesTable, tagsTable, noteTagsTable, linksTable, storagesTable, filesTable } from "../db/schema.js";
import { eq, and, sql } from "drizzle-orm";
import { authMiddleware, AuthRequest } from "../middleware/auth.js";
import type { Response } from "express";

const router = Router();
router.use(authMiddleware);

async function getNoteTags(noteId: number) {
  const rows = await db.select({ tag: tagsTable }).from(noteTagsTable)
    .innerJoin(tagsTable, eq(noteTagsTable.tagId, tagsTable.id))
    .where(eq(noteTagsTable.noteId, noteId));
  return rows.map(r => r.tag);
}

async function parseAndSaveLinks(noteId: number, content: string, storageId: number) {
  const matches = content.match(/\[\[([^\]]+)\]\]/g) || [];
  const titles = matches.map((m: string) => m.slice(2, -2).trim());
  await db.delete(linksTable).where(eq(linksTable.sourceNoteId, noteId));
  for (const title of titles) {
    const [target] = await db.select().from(notesTable)
      .where(and(eq(notesTable.title, title), eq(notesTable.storageId, storageId))).limit(1);
    if (target && target.id !== noteId) {
      try {
        await db.insert(linksTable).values({ sourceNoteId: noteId, targetNoteId: target.id }).onConflictDoNothing();
      } catch {}
    }
  }
}

// Search notes in user's own storages
router.get("/search", async (req: AuthRequest, res: Response) => {
  try {
    const q = req.query.q as string;
    const storageId = req.query.storageId ? parseInt(req.query.storageId as string) : undefined;
    if (!q) { res.json([]); return; }

    const client = await pool.connect();
    try {
      let query = `SELECT n.* FROM "Note" n JOIN "Storage" s ON n.storage_id = s.id WHERE s.owner_id = $1 AND (n.title ILIKE $2 OR n.content ILIKE $2)`;
      const params: (number | string)[] = [req.userId!, `%${q}%`];
      if (storageId) { query += ` AND n.storage_id = $${params.length + 1}`; params.push(storageId); }
      query += " ORDER BY n.updated_at DESC LIMIT 50";
      const result = await client.query(query, params);
      const notes = await Promise.all(result.rows.map(async (row: Record<string, unknown>) => ({
        id: row.id, title: row.title, content: row.content,
        isPublic: row.is_public,
        storageId: row.storage_id, authorId: row.author_id,
        createdAt: row.created_at, updatedAt: row.updated_at,
        tags: await getNoteTags(row.id as number),
      })));
      res.json(notes);
    } finally { client.release(); }
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// Global search across public storages from other users
router.get("/search-global", async (req: AuthRequest, res: Response) => {
  try {
    const q = req.query.q as string;
    if (!q) { res.json([]); return; }

    const client = await pool.connect();
    try {
      const query = `
        SELECT n.*, s.name as storage_name, s.is_public, u.email as owner_email, u.first_name as owner_first_name, u.last_name as owner_last_name
        FROM "Note" n
        JOIN "Storage" s ON n.storage_id = s.id
        JOIN "User" u ON s.owner_id = u.id
        WHERE s.is_public = true
          AND n.is_public = true
          AND s.owner_id != $1
          AND (n.title ILIKE $2 OR n.content ILIKE $2)
        ORDER BY n.updated_at DESC
        LIMIT 50
      `;
      const result = await client.query(query, [req.userId!, `%${q}%`]);
      const notes = await Promise.all(result.rows.map(async (row: Record<string, unknown>) => ({
        id: row.id,
        title: row.title,
        content: row.content,
        isPublic: row.is_public,
        storageId: row.storage_id,
        storageName: row.storage_name,
        authorId: row.author_id,
        ownerEmail: row.owner_email,
        ownerFirstName: row.owner_first_name,
        ownerLastName: row.owner_last_name,
        createdAt: row.created_at,
        updatedAt: row.updated_at,
        tags: await getNoteTags(row.id as number),
      })));
      res.json(notes);
    } finally { client.release(); }
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.get("/", async (req: AuthRequest, res: Response) => {
  try {
    const storageId = parseInt(req.query.storageId as string);
    if (!storageId) { res.status(400).json({ error: "storageId обязателен" }); return; }

    const [storage] = await db.select().from(storagesTable)
      .where(eq(storagesTable.id, storageId)).limit(1);
    if (!storage) { res.status(404).json({ error: "Хранилище не найдено" }); return; }
    if (storage.ownerId !== req.userId && !storage.isPublic) {
      res.status(403).json({ error: "Доступ запрещён" }); return;
    }

    const isOwner = storage.ownerId === req.userId;
    let notes;
    if (isOwner) {
      notes = await db.select().from(notesTable).where(eq(notesTable.storageId, storageId))
        .orderBy(sql`${notesTable.updatedAt} DESC`);
    } else {
      notes = await db.select().from(notesTable)
        .where(and(eq(notesTable.storageId, storageId), eq(notesTable.isPublic, true)))
        .orderBy(sql`${notesTable.updatedAt} DESC`);
    }
    const result = await Promise.all(notes.map(async (n) => ({ ...n, tags: await getNoteTags(n.id) })));
    res.json(result);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.post("/", async (req: AuthRequest, res: Response) => {
  try {
    const { title, content, storageId, isPublic } = req.body;
    if (!title || !storageId) { res.status(400).json({ error: "Название и хранилище обязательны" }); return; }
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Доступ запрещён" }); return; }
    const [note] = await db.insert(notesTable).values({
      title, content: content || "", storageId, authorId: req.userId!,
      isPublic: isPublic !== undefined ? !!isPublic : true,
    }).returning();
    if (content) await parseAndSaveLinks(note.id, content, storageId);
    res.status(201).json({ ...note, tags: [] });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.get("/:id/backlinks", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const links = await db.select({ sourceNote: notesTable }).from(linksTable)
      .innerJoin(notesTable, eq(linksTable.sourceNoteId, notesTable.id))
      .where(eq(linksTable.targetNoteId, id));
    const notes = await Promise.all(links.map(async (l) => ({ ...l.sourceNote, tags: await getNoteTags(l.sourceNote.id) })));
    res.json(notes);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.get("/:noteId/tags/:tagId", async (_req, _res) => { _res.status(404).end(); });

router.get("/:noteId/files", async (req: AuthRequest, res: Response) => {
  try {
    const noteId = parseInt(String(req.params.noteId));
    const files = await db.select().from(filesTable).where(eq(filesTable.noteId, noteId));
    res.json(files);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.get("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const [note] = await db.select().from(notesTable).where(eq(notesTable.id, id)).limit(1);
    if (!note) { res.status(404).json({ error: "Заметка не найдена" }); return; }

    // Check access: owner always, non-owner only if note is public and storage is public
    const [storage] = await db.select().from(storagesTable).where(eq(storagesTable.id, note.storageId)).limit(1);
    if (!storage) { res.status(404).json({ error: "Хранилище не найдено" }); return; }
    const isOwner = storage.ownerId === req.userId;
    if (!isOwner && (!storage.isPublic || !note.isPublic)) {
      res.status(403).json({ error: "Доступ запрещён" }); return;
    }

    const tags = await getNoteTags(id);
    const backlinksRaw = await db.select({ sourceNote: notesTable }).from(linksTable)
      .innerJoin(notesTable, eq(linksTable.sourceNoteId, notesTable.id))
      .where(eq(linksTable.targetNoteId, id));
    const backlinks = await Promise.all(backlinksRaw.map(async (l) => ({ ...l.sourceNote, tags: await getNoteTags(l.sourceNote.id) })));
    const files = await db.select().from(filesTable).where(eq(filesTable.noteId, id));
    res.json({ ...note, tags, backlinks, files });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.put("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const { title, content, isPublic } = req.body;
    const [note] = await db.select().from(notesTable).where(eq(notesTable.id, id)).limit(1);
    if (!note) { res.status(404).json({ error: "Заметка не найдена" }); return; }
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, note.storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Доступ запрещён" }); return; }
    const updates: Partial<typeof notesTable.$inferInsert> = { updatedAt: new Date() };
    if (title !== undefined) updates.title = title;
    if (content !== undefined) updates.content = content;
    if (isPublic !== undefined) updates.isPublic = !!isPublic;
    const [updated] = await db.update(notesTable).set(updates).where(eq(notesTable.id, id)).returning();
    if (content !== undefined) await parseAndSaveLinks(id, content, note.storageId);
    const tags = await getNoteTags(id);
    res.json({ ...updated, tags });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.delete("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const [note] = await db.select().from(notesTable).where(eq(notesTable.id, id)).limit(1);
    if (!note) { res.status(404).json({ error: "Заметка не найдена" }); return; }
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, note.storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Доступ запрещён" }); return; }
    await db.delete(notesTable).where(eq(notesTable.id, id));
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
