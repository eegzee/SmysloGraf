import { Router } from "express";
import { db } from "../db/index.js";
import { savedStoragesTable, storagesTable, usersTable, notesTable, storageTagsTable, tagsTable } from "../db/schema.js";
import { eq, and, count } from "drizzle-orm";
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

// GET /api/saved-storages — list all storages saved by current user
router.get("/", async (req: AuthRequest, res: Response) => {
  try {
    const rows = await db
      .select({
        savedAt: savedStoragesTable.savedAt,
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
      .from(savedStoragesTable)
      .innerJoin(storagesTable, eq(savedStoragesTable.storageId, storagesTable.id))
      .innerJoin(usersTable, eq(storagesTable.ownerId, usersTable.id))
      .where(eq(savedStoragesTable.userId, req.userId!));

    const result = await Promise.all(rows.map(async (row) => {
      const [nc] = await db.select({ count: count() }).from(notesTable).where(eq(notesTable.storageId, row.id));
      const tags = await getStorageTags(row.id);
      return { ...row, noteCount: Number(nc?.count ?? 0), tags };
    }));

    res.json(result);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// GET /api/saved-storages/ids — just the saved storage IDs for quick lookup
router.get("/ids", async (req: AuthRequest, res: Response) => {
  try {
    const rows = await db.select({ storageId: savedStoragesTable.storageId })
      .from(savedStoragesTable)
      .where(eq(savedStoragesTable.userId, req.userId!));
    res.json(rows.map(r => r.storageId));
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// POST /api/saved-storages/:storageId — save a storage to library
router.post("/:storageId", async (req: AuthRequest, res: Response) => {
  try {
    const storageId = parseInt(String(req.params.storageId));
    const [storage] = await db.select().from(storagesTable).where(eq(storagesTable.id, storageId)).limit(1);
    if (!storage) { res.status(404).json({ error: "Not Found" }); return; }
    if (storage.ownerId === req.userId) {
      res.status(400).json({ error: "Нельзя сохранить собственное хранилище" }); return;
    }
    if (!storage.isPublic) {
      res.status(403).json({ error: "Хранилище не является публичным" }); return;
    }
    await db.insert(savedStoragesTable).values({ userId: req.userId!, storageId }).onConflictDoNothing();
    res.status(201).json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

// DELETE /api/saved-storages/:storageId — remove from library
router.delete("/:storageId", async (req: AuthRequest, res: Response) => {
  try {
    const storageId = parseInt(String(req.params.storageId));
    await db.delete(savedStoragesTable)
      .where(and(eq(savedStoragesTable.userId, req.userId!), eq(savedStoragesTable.storageId, storageId)));
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
