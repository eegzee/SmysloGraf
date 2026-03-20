import { Router } from "express";
import { db } from "../db/index.js";
import { storagesTable, notesTable, usersTable, storageTagsTable, tagsTable } from "../db/schema.js";
import { eq, and, count, ne } from "drizzle-orm";
import { authMiddleware, AuthRequest } from "../middleware/auth.js";
import type { Response } from "express";

const router = Router();
router.use(authMiddleware);

async function getStorageTags(storageId: number) {
  const rows = await db.select({ tag: tagsTable }).from(storageTagsTable)
    .innerJoin(tagsTable, eq(storageTagsTable.tagId, tagsTable.id))
    .where(eq(storageTagsTable.storageId, storageId));
  return rows.map(r => r.tag);
}

async function withNoteCount(storage: typeof storagesTable.$inferSelect) {
  const [nc] = await db.select({ count: count() }).from(notesTable).where(eq(notesTable.storageId, storage.id));
  const tags = await getStorageTags(storage.id);
  return { ...storage, noteCount: Number(nc?.count ?? 0), tags };
}

// Get current user's storages
router.get("/", async (req: AuthRequest, res: Response) => {
  try {
    const storages = await db.select().from(storagesTable).where(eq(storagesTable.ownerId, req.userId!));
    const result = await Promise.all(storages.map(withNoteCount));
    res.json(result);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// Get public storages from other users (global discovery)
router.get("/public", async (req: AuthRequest, res: Response) => {
  try {
    const rows = await db
      .select({
        id: storagesTable.id,
        name: storagesTable.name,
        isPublic: storagesTable.isPublic,
        ownerId: storagesTable.ownerId,
        createdAt: storagesTable.createdAt,
        updatedAt: storagesTable.updatedAt,
        ownerEmail: usersTable.email,
        ownerFirstName: usersTable.firstName,
        ownerLastName: usersTable.lastName,
      })
      .from(storagesTable)
      .innerJoin(usersTable, eq(storagesTable.ownerId, usersTable.id))
      .where(and(eq(storagesTable.isPublic, true), ne(storagesTable.ownerId, req.userId!)));

    const result = await Promise.all(rows.map(async (row) => {
      const [nc] = await db.select({ count: count() }).from(notesTable).where(eq(notesTable.storageId, row.id));
      const tags = await getStorageTags(row.id);
      return { ...row, noteCount: Number(nc?.count ?? 0), tags };
    }));
    res.json(result);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// Get single storage by ID (accessible if owner OR public)
router.get("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const [row] = await db
      .select({
        id: storagesTable.id,
        name: storagesTable.name,
        isPublic: storagesTable.isPublic,
        path: storagesTable.path,
        ownerId: storagesTable.ownerId,
        createdAt: storagesTable.createdAt,
        updatedAt: storagesTable.updatedAt,
        ownerEmail: usersTable.email,
        ownerFirstName: usersTable.firstName,
        ownerLastName: usersTable.lastName,
      })
      .from(storagesTable)
      .innerJoin(usersTable, eq(storagesTable.ownerId, usersTable.id))
      .where(eq(storagesTable.id, id))
      .limit(1);
    if (!row) { res.status(404).json({ error: "Not Found" }); return; }
    if (!row.isPublic && row.ownerId !== req.userId) {
      res.status(403).json({ error: "Доступ запрещён" }); return;
    }
    const [nc] = await db.select({ count: count() }).from(notesTable).where(eq(notesTable.storageId, id));
    const tags = await getStorageTags(id);
    res.json({ ...row, noteCount: Number(nc?.count ?? 0), tags });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.post("/", async (req: AuthRequest, res: Response) => {
  try {
    const { name, isPublic } = req.body;
    if (!name) { res.status(400).json({ error: "Bad Request", message: "Название обязательно" }); return; }
    const [storage] = await db.insert(storagesTable).values({ name, isPublic: !!isPublic, ownerId: req.userId! }).returning();
    res.status(201).json({ ...storage, noteCount: 0, tags: [] });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.put("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const { name, isPublic } = req.body;
    const [existing] = await db.select().from(storagesTable).where(and(eq(storagesTable.id, id), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!existing) { res.status(404).json({ error: "Not Found" }); return; }
    const updateData: Partial<typeof storagesTable.$inferInsert> = { updatedAt: new Date() };
    if (name !== undefined) updateData.name = name;
    if (isPublic !== undefined) updateData.isPublic = !!isPublic;
    const [updated] = await db.update(storagesTable).set(updateData).where(eq(storagesTable.id, id)).returning();
    const result = await withNoteCount(updated);
    res.json(result);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.delete("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const [existing] = await db.select().from(storagesTable).where(and(eq(storagesTable.id, id), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!existing) { res.status(404).json({ error: "Not Found" }); return; }
    await db.delete(storagesTable).where(eq(storagesTable.id, id));
    res.json({ success: true, message: "Хранилище удалено" });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
