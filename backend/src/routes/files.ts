import { Router } from "express";
import multer from "multer";
import path from "path";
import fs from "fs";
import { db } from "../db/index.js";
import { filesTable, notesTable, storagesTable } from "../db/schema.js";
import { eq, and } from "drizzle-orm";
import { authMiddleware, AuthRequest } from "../middleware/auth.js";
import type { Response } from "express";
import "dotenv/config";

const UPLOAD_DIR = process.env.UPLOAD_DIR || "./uploads";
if (!fs.existsSync(UPLOAD_DIR)) {
  fs.mkdirSync(UPLOAD_DIR, { recursive: true });
}

const storage = multer.diskStorage({
  destination: (_req, _file, cb) => cb(null, UPLOAD_DIR),
  filename: (_req, file, cb) => {
    const unique = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
    cb(null, `${unique}${path.extname(file.originalname)}`);
  },
});

const upload = multer({
  storage,
  limits: { fileSize: parseInt(process.env.MAX_FILE_SIZE || "10485760") },
});

const router = Router();
router.use(authMiddleware);

router.post("/", upload.single("file"), async (req: AuthRequest, res: Response) => {
  try {
    if (!req.file) { res.status(400).json({ error: "No file uploaded" }); return; }
    const noteId = parseInt(req.body.noteId);
    if (!noteId) { res.status(400).json({ error: "noteId required" }); return; }

    const [note] = await db.select().from(notesTable).where(eq(notesTable.id, noteId)).limit(1);
    if (!note) { res.status(404).json({ error: "Note not found" }); return; }

    const [storageRow] = await db.select().from(storagesTable)
      .where(and(eq(storagesTable.id, note.storageId), eq(storagesTable.ownerId, req.userId!))).limit(1);
    if (!storageRow) { res.status(403).json({ error: "Forbidden" }); return; }

    const [file] = await db.insert(filesTable).values({
      filename: req.file.originalname,
      filepath: req.file.path,
      mimetype: req.file.mimetype,
      sizeBytes: req.file.size,
      noteId,
    }).returning();

    res.status(201).json(file);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.get("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const [file] = await db.select().from(filesTable).where(eq(filesTable.id, id)).limit(1);
    if (!file) { res.status(404).json({ error: "File not found" }); return; }
    res.download(path.resolve(file.filepath), file.filename);
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

router.delete("/:id", async (req: AuthRequest, res: Response) => {
  try {
    const id = parseInt(String(req.params.id));
    const [file] = await db.select().from(filesTable).where(eq(filesTable.id, id)).limit(1);
    if (!file) { res.status(404).json({ error: "File not found" }); return; }
    try { fs.unlinkSync(path.resolve(file.filepath)); } catch {}
    await db.delete(filesTable).where(eq(filesTable.id, id));
    res.json({ success: true });
  } catch (err) { console.error(err); res.status(500).json({ error: "Internal Server Error" }); }
});

export default router;
