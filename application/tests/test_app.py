import json
from app import app

def test_process_valid_geojson():
    client = app.test_client()

    valid_geojson = {
        "type": "Point",
        "coordinates": [125.6, 10.1]
    }

    response = client.post("/process", json=valid_geojson)
    assert response.status_code == 200

def test_process_invalid_geojson():
    client = app.test_client()

    invalid_geojson = {
        "type": "InvalidType",
        "coordinates": []
    }

    response = client.post("/process", json=invalid_geojson)
    assert response.status_code == 400
