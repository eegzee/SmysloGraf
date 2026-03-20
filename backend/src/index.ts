import "dotenv/config";
import app from "./app.js";

const PORT = parseInt(process.env.PORT || "3001", 10);

app.listen(PORT, () => {
  console.log(`SmysloGraf server running on http://localhost:${PORT}`);
});
