const express = require("express");
const os = require("os");

const app = express();
const PORT = 8080;

const env = (k) => process.env[k] || "unknown";

app.get("/", (req, res) => {
  res.send(`
    <dl>
      <dt>Machine ID</dt>
      <dd>${env("FLY_MACHINE_ID")}</dd>

      <dt>Machine Name</dt>
      <dd>${env("FLY_APP_NAME")}</dd>

      <dt>Image</dt>
      <dd>${env("FLY_IMAGE_REF")}</dd>

      <dt>Created At</dt>
      <dd>${env("FLY_MACHINE_VERSION")}</dd>

      <dt>Region</dt>
      <dd>${env("FLY_REGION")}</dd>

      <dt>Private IP</dt>
      <dd>${env("FLY_PRIVATE_IP") || os.hostname()}</dd>

      <dt>State</dt>
      <dd>running</dd>
    </dl>
  `);
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});