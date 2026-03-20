import express from "express";
import cors from "cors";
import "dotenv/config";
import router from "./routes/index.js";

const app = express();

app.use(cors({
  origin: process.env.FRONTEND_URL === "*" ? true : (process.env.FRONTEND_URL || "http://localhost:5000"),
  credentials: true,
}));

app.use(express.json({ limit: "10mb" }));
app.use(express.urlencoded({ extended: true }));

app.use("/api", router);

app.use((err: Error, _req: express.Request, res: express.Response, _next: express.NextFunction) => {
  console.error(err);
  res.status(500).json({ error: "Internal Server Error", message: err.message });
});

export default app;
