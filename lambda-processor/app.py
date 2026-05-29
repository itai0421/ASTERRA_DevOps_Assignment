import json
import boto3
import psycopg2
import geojson
import os

s3 = boto3.client("s3")

DB_HOST = os.environ["DB_HOST"]
DB_USER = os.environ["DB_USER"]
DB_PASS = os.environ["DB_PASS"]
DB_NAME = "postgres"

def lambda_handler(event, context):
    print("Event received:", json.dumps(event))

    # Extract S3 info
    record = event["Records"][0]
    bucket = record["s3"]["bucket"]["name"]
    key = record["s3"]["object"]["key"]

    print(f"Processing file: s3://{bucket}/{key}")

    # Download file
    tmp_path = f"/tmp/{key.split('/')[-1]}"
    s3.download_file(bucket, key, tmp_path)

    # Load GeoJSON
    with open(tmp_path, "r") as f:
        data = json.load(f)

    # Validate GeoJSON
    try:
        geojson_obj = geojson.loads(json.dumps(data))
        if not geojson_obj.is_valid:
            raise ValueError("Invalid GeoJSON")
    except Exception as e:
        print("GeoJSON validation failed:", e)
        return {"status": "error", "message": "Invalid GeoJSON"}

    # Insert into PostGIS
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            user=DB_USER,
            password=DB_PASS,
            dbname=DB_NAME
        )
        cur = conn.cursor()

        cur.execute("""
            INSERT INTO geojson_data (data)
            VALUES (%s)
        """, [json.dumps(data)])

        conn.commit()
        cur.close()
        conn.close()

        print("GeoJSON inserted successfully!")

    except Exception as e:
        print("Database error:", e)
        return {"status": "error", "message": "DB insert failed"}

    return {"status": "success", "file": key}
