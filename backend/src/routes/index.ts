import { Router } from "express";
import authRouter from "./auth.js";
import storagesRouter from "./storages.js";
import notesRouter from "./notes.js";
import tagsRouter from "./tags.js";
import notesTagsRouter from "./notesTags.js";
import filesRouter from "./files.js";
import storageTagsRouter from "./storageTags.js";
import savedStoragesRouter from "./savedStorages.js";

const router = Router();

router.get("/healthz", (_req, res) => res.json({ status: "ok" }));
router.use("/auth", authRouter);
router.use("/storages", storagesRouter);
router.use("/storages/:storageId/tags", storageTagsRouter);
router.use("/notes", notesRouter);
router.use("/notes/:noteId/tags", notesTagsRouter);
router.use("/tags", tagsRouter);
router.use("/files", filesRouter);
router.use("/saved-storages", savedStoragesRouter);

export default router;
