from flask import Flask
import os

app = Flask(__name__)

def env(key):
    return os.getenv(key, "unknown")

@app.route("/")
def home():
    return f"""
    <dl>
      <dt>Machine ID</dt>
      <dd>{env("FLY_MACHINE_ID")}</dd>

      <dt>Machine Name</dt>
      <dd>{env("FLY_APP_NAME")}</dd>

      <dt>Image</dt>
      <dd>{env("FLY_IMAGE_REF")}</dd>

      <dt>Created At</dt>
      <dd>{env("FLY_MACHINE_CREATED_AT")}</dd>

      <dt>Region</dt>
      <dd>{env("FLY_REGION")}</dd>

      <dt>Private IP</dt>
      <dd>{env("FLY_PRIVATE_IP")}</dd>

      <dt>State</dt>
      <dd>{env("FLY_MACHINE_STATE")}</dd>
    </dl>
    """

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)