import geojson
import json

def validate_geojson(data):
    try:
        geojson_obj = geojson.loads(json.dumps(data))
        return geojson_obj.is_valid
    except Exception:
        return False
