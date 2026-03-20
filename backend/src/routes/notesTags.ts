import { Router } from "express";
import { db } from "../db/index.js";
import { noteTagsTable, notesTable, storagesTable } from "../db/schema.js";
import { eq, and } from "drizzle-orm";
import { authMiddleware, AuthRequest } from "../middleware/auth.js";
import type { Response } from "express";

const router = Router({ mergeParams: true });
router.use(authMiddleware);

router.post("/:tagId", async (req: AuthRequest, res: Response) => {
  try {
    const noteId = parseInt(String(req.params.noteId));
    const tagId = parseInt(String(req.params.tagId));
    const [note] = await db.select().from(notesTable).where(eq(notesTable.id, noteId)).limit(1);
    if (!note) { res.status(404).json({ error: "Note not found" }); return; }
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, note.storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Forbidden" }); return; }
    await db.insert(noteTagsTable).values({ noteId, tagId }).onConflictDoNothing();
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.delete("/:tagId", async (req: AuthRequest, res: Response) => {
  try {
    const noteId = parseInt(String(req.params.noteId));
    const tagId = parseInt(String(req.params.tagId));
    const [note] = await db.select().from(notesTable).where(eq(notesTable.id, noteId)).limit(1);
    if (!note) { res.status(404).json({ error: "Note not found" }); return; }
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, note.storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Forbidden" }); return; }
    await db.delete(noteTagsTable).where(and(eq(noteTagsTable.noteId, noteId), eq(noteTagsTable.tagId, tagId)));
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
