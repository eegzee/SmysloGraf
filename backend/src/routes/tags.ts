import { Router } from "express";
import { db } from "../db/index.js";
import { tagsTable, noteTagsTable, notesTable } from "../db/schema.js";
import { eq, inArray } from "drizzle-orm";
import { authMiddleware, AuthRequest } from "../middleware/auth.js";
import type { Response } from "express";

const router = Router();
router.use(authMiddleware);

router.get("/", async (_req: AuthRequest, res: Response) => {
  try {
    const allTags = await db.select().from(tagsTable).orderBy(tagsTable.name);
    res.json(allTags);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.post("/", async (req: AuthRequest, res: Response) => {
  try {
    const { name, color } = req.body;
    if (!name) { res.status(400).json({ error: "Название обязательно" }); return; }
    const existing = await db.select().from(tagsTable).where(eq(tagsTable.name, name.trim())).limit(1);
    if (existing.length > 0) { res.status(200).json(existing[0]); return; }
    const [tag] = await db.insert(tagsTable).values({ name: name.trim(), color: color || "#6366f1" }).returning();
    res.status(201).json(tag);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.put("/:tagId", async (req: AuthRequest, res: Response) => {
  try {
    const tagId = parseInt(String(req.params.tagId));
    const { name, color } = req.body;
    const updateData: Partial<typeof tagsTable.$inferInsert> = {};
    if (name !== undefined) updateData.name = name.trim();
    if (color !== undefined) updateData.color = color;
    const [updated] = await db.update(tagsTable).set(updateData).where(eq(tagsTable.id, tagId)).returning();
    if (!updated) { res.status(404).json({ error: "Тег не найден" }); return; }
    res.json(updated);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.delete("/:tagId", async (req: AuthRequest, res: Response) => {
  try {
    const tagId = parseInt(String(req.params.tagId));
    await db.delete(noteTagsTable).where(eq(noteTagsTable.tagId, tagId));
    await db.delete(tagsTable).where(eq(tagsTable.id, tagId));
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.get("/:tagId/notes", async (req: AuthRequest, res: Response) => {
  try {
    const tagId = parseInt(String(req.params.tagId));
    const noteLinks = await db.select({ noteId: noteTagsTable.noteId }).from(noteTagsTable).where(eq(noteTagsTable.tagId, tagId));
    const noteIds = noteLinks.map(l => l.noteId);
    if (noteIds.length === 0) { res.json([]); return; }
    const notes = await db.select().from(notesTable).where(inArray(notesTable.id, noteIds));
    res.json(notes.map(n => ({ ...n, tags: [] })));
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
