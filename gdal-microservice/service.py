from flask import Flask, request, jsonify
import subprocess
import boto3
import os
import uuid

app = Flask(__name__)
s3 = boto3.client("s3")

TMP_DIR = "/tmp"

@app.route("/convert", methods=["POST"])
def convert_raster():
    body = request.get_json()

    bucket = body.get("bucket")
    key = body.get("key")
    output_format = body.get("format", "GTiff")

    if not bucket or not key:
        return jsonify({"error": "Missing bucket or key"}), 400

    input_path = f"{TMP_DIR}/{uuid.uuid4()}-{key.split('/')[-1]}"
    output_path = f"{input_path}.tif"

    # Download from S3
    s3.download_file(bucket, key, input_path)

    # Run GDAL translate
    cmd = ["gdal_translate", "-of", output_format, input_path, output_path]
    subprocess.run(cmd, check=True)

    # Upload back to S3
    output_key = f"processed/{os.path.basename(output_path)}"
    s3.upload_file(output_path, bucket, output_key)

    return jsonify({
        "status": "success",
        "output_key": output_key
    })

@app.route("/", methods=["GET"])
def health():
    return jsonify({"status": "ok", "service": "gdal-microservice"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
