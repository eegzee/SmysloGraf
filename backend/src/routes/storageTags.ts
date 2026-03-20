import { Router } from "express";
import { db } from "../db/index.js";
import { storageTagsTable, tagsTable, storagesTable } from "../db/schema.js";
import { eq, and } from "drizzle-orm";
import { authMiddleware, AuthRequest } from "../middleware/auth.js";
import type { Response } from "express";

const router = Router({ mergeParams: true });
router.use(authMiddleware);

// GET /api/storages/:storageId/tags
router.get("/", async (req: AuthRequest, res: Response) => {
  try {
    const storageId = parseInt(String(req.params.storageId));
    const [storage] = await db.select().from(storagesTable).where(eq(storagesTable.id, storageId)).limit(1);
    if (!storage) { res.status(404).json({ error: "Not Found" }); return; }
    if (!storage.isPublic && storage.ownerId !== req.userId) {
      res.status(403).json({ error: "Доступ запрещён" }); return;
    }
    const rows = await db.select({ tag: tagsTable }).from(storageTagsTable)
      .innerJoin(tagsTable, eq(storageTagsTable.tagId, tagsTable.id))
      .where(eq(storageTagsTable.storageId, storageId));
    res.json(rows.map(r => r.tag));
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// POST /api/storages/:storageId/tags/:tagId
router.post("/:tagId", async (req: AuthRequest, res: Response) => {
  try {
    const storageId = parseInt(String(req.params.storageId));
    const tagId = parseInt(String(req.params.tagId));
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Доступ запрещён" }); return; }
    await db.insert(storageTagsTable).values({ storageId, tagId }).onConflictDoNothing();
    res.status(201).json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// DELETE /api/storages/:storageId/tags/:tagId
router.delete("/:tagId", async (req: AuthRequest, res: Response) => {
  try {
    const storageId = parseInt(String(req.params.storageId));
    const tagId = parseInt(String(req.params.tagId));
    const [storage] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storage) { res.status(403).json({ error: "Доступ запрещён" }); return; }
    await db.delete(storageTagsTable)
      .where(and(eq(storageTagsTable.storageId, storageId), eq(storageTagsTable.tagId, tagId)));
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
