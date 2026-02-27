import express from "express";

const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (_, res) => {
  res.json({
    message: "Hello from a container!",
    service: "hello-node",
    pod: process.env.POD_NAME || "unknown",
    time: new Date().toISOString(),
  });
});

app.get("/readyz", (_, res) => res.status(200).send("ready"));
app.get("/healthz", (_, res) => res.status(200).send("ok"));

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
