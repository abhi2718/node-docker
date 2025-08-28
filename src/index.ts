import express, { Request, Response } from "express";

const app = express();
const port = 3000;

app.get("/", (req: Request, res: Response) => {
  const id = req.body;
  console.log(id);
  res.json({
    success: true,
    message: "Hello I am from Docker Container.",
  });
});

app.listen(port, () => {
  console.log(`Server is running at http://localhost:${port}`);
});
