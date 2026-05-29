from flask import Flask, request, jsonify
import psycopg2
import json
from utils.geojson_validator import validate_geojson

app = Flask(__name__)

DB_HOST = "postgres"
DB_USER = "admin"
DB_PASS = "admin"
DB_NAME = "postgres"

def insert_geojson_to_db(geojson_data):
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
    """, [json.dumps(geojson_data)])

    conn.commit()
    cur.close()
    conn.close()

@app.route("/process", methods=["POST"])
def process_geojson():
    data = request.get_json()

    if not validate_geojson(data):
        return jsonify({"error": "Invalid GeoJSON"}), 400

    insert_geojson_to_db(data)

    return jsonify({"status": "success"}), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
