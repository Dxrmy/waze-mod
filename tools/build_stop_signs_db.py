import json
import os
import sqlite3
import urllib.parse
import urllib.request

query = (
    '[out:json][timeout:180];'
    'area["ISO3166-1"="GB"][admin_level=2]->.uk;'
    'node["highway"="stop"](area.uk);'
    'out body;'
)
data = urllib.parse.urlencode({"data": query}).encode("utf-8")
endpoints = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.kumi.systems/api/interpreter",
]

resp_json = None
for url in endpoints:
    try:
        print(f"Querying {url}...")
        req = urllib.request.Request(
            url, data=data, headers={"User-Agent": "WazeStopSignsExtractor/1.0"}
        )
        with urllib.request.urlopen(req, timeout=180) as r:
            resp_json = json.loads(r.read().decode("utf-8"))
        break
    except Exception as e:
        print(f"Failed {url}: {e}")

if not resp_json:
    raise SystemExit("All Overpass endpoints failed")

elements = resp_json.get("elements", [])
print(f"Fetched {len(elements)} stop sign nodes")

db_path = r"C:\Users\kmric\waze_mod\waze_src\assets\stop_signs.db"
if os.path.exists(db_path):
    os.remove(db_path)

conn = sqlite3.connect(db_path)
cur = conn.cursor()
cur.execute(
    "CREATE TABLE stop_signs (id INTEGER PRIMARY KEY, lat_e6 INTEGER NOT NULL, lon_e6 INTEGER NOT NULL);"
)
cur.executemany(
    "INSERT OR IGNORE INTO stop_signs (id, lat_e6, lon_e6) VALUES (?, ?, ?)",
    (
        (e["id"], int(round(e["lat"] * 1_000_000)), int(round(e["lon"] * 1_000_000)))
        for e in elements
        if "lat" in e and "lon" in e
    ),
)
cur.execute("CREATE INDEX idx_lat_lon ON stop_signs(lat_e6, lon_e6);")
conn.commit()
count = cur.execute("SELECT COUNT(*) FROM stop_signs").fetchone()[0]
sample = cur.execute("SELECT * FROM stop_signs LIMIT 3").fetchall()
conn.close()
print(f"Saved {db_path} ({os.path.getsize(db_path)} bytes), rows={count}, sample={sample}")
