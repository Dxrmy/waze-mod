import json, math, os, sqlite3, time, urllib.parse, urllib.request
from PIL import Image, ImageDraw, ImageFont

ROOT = r"C:\Users\kmric\waze_mod"
ASSETS = os.path.join(ROOT, "waze_src", "assets")
os.makedirs(ASSETS, exist_ok=True)

# --- 1. Sample exact Waze pin palette & generate 4x supersampled icons ---
ref = Image.open(os.path.join(ROOT, "bigpin_traffic_light@3x.png")).convert("RGBA")
pixels = [p for p in ref.getdata() if p[3] > 200]
WAZE_RED  = max(pixels, key=lambda p: p[0] - p[1] - p[2])
WAZE_NAVY = min(pixels, key=lambda p: p[0] + p[1] + p[2])
WAZE_WHITE = (255, 255, 255, 255)
WAZE_BLUE  = (51, 168, 255, 255)
WAZE_AMBER = (255, 196, 54, 255)
WAZE_DARK  = (34, 44, 58, 255)

S = 4
W, H = 79 * S, 120 * S
CX, CY = W // 2, int(H * 0.42)
R_OUT = int(W * 0.43)
R_MID = int(R_OUT * 0.90)
R_IN  = int(R_OUT * 0.80)

def new_pin_canvas():
    img = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    post_w = int(W * 0.14)
    draw.rounded_rectangle(
        [CX - post_w // 2, CY + int(R_OUT * 0.65), CX + post_w // 2, int(H * 0.92)],
        radius=post_w // 2, fill=WAZE_NAVY
    )
    return img, draw

def save_variants(img, base_name):
    for suffix, size in [("@3x", (79, 120)), ("@2x", (53, 80)), ("", (27, 40))]:
        out = img.resize(size, Image.Resampling.LANCZOS)
        out.save(os.path.join(ASSETS, f"{base_name}{suffix}.png"))
        out.save(os.path.join(ROOT, f"{base_name}{suffix}.png"))
    print(f"Generated {base_name} (@1x/@2x/@3x)")

def load_font(sz):
    for path in ["C:/Windows/Fonts/arialbd.ttf", "C:/Windows/Fonts/segoeuib.ttf"]:
        if os.path.exists(path):
            return ImageFont.truetype(path, sz)
    return ImageFont.load_default()

# (A) Bus Gate: UK red prohibited ring + white center + bold BUS
img, d = new_pin_canvas()
d.ellipse([CX - R_OUT, CY - R_OUT, CX + R_OUT, CY + R_OUT], fill=WAZE_NAVY)
d.ellipse([CX - R_MID, CY - R_MID, CX + R_MID, CY + R_MID], fill=WAZE_RED)
r_w = int(R_OUT * 0.64)
d.ellipse([CX - r_w, CY - r_w, CX + r_w, CY + r_w], fill=WAZE_WHITE)
font = load_font(int(r_w * 0.72))
bb = d.textbbox((0, 0), "BUS", font=font)
d.text((CX - (bb[2] - bb[0]) / 2 - bb[0], CY - (bb[3] - bb[1]) / 2 - bb[1]), "BUS", fill=WAZE_NAVY, font=font)
save_variants(img, "bus_gate")

# (B) Zebra Crossing: Dark navy circle + amber Belisha glow top + crisp zebra stripes
img, d = new_pin_canvas()
d.ellipse([CX - R_OUT, CY - R_OUT, CX + R_OUT, CY + R_OUT], fill=WAZE_NAVY)
d.ellipse([CX - R_MID, CY - R_MID, CX + R_MID, CY + R_MID], fill=WAZE_WHITE)
d.ellipse([CX - R_IN, CY - R_IN, CX + R_IN, CY + R_IN], fill=WAZE_DARK)
# Belisha beacon orb
orb_r = int(R_IN * 0.24)
d.ellipse([CX - orb_r, CY - int(R_IN * 0.62) - orb_r, CX + orb_r, CY - int(R_IN * 0.62) + orb_r], fill=WAZE_AMBER)
# 3 bold white zebra stripes in lower half
sw, sh = int(R_IN * 0.22), int(R_IN * 0.56)
sy = CY - int(R_IN * 0.08)
for dx in (-int(R_IN * 0.44), 0, int(R_IN * 0.44)):
    d.rounded_rectangle([CX + dx - sw // 2, sy, CX + dx + sw // 2, sy + sh], radius=8, fill=WAZE_WHITE)
save_variants(img, "zebra_crossing")

# (C) Speed Bump: Amber warning circle + dark navy speed-hump arch
img, d = new_pin_canvas()
d.ellipse([CX - R_OUT, CY - R_OUT, CX + R_OUT, CY + R_OUT], fill=WAZE_NAVY)
d.ellipse([CX - R_MID, CY - R_MID, CX + R_MID, CY + R_MID], fill=WAZE_WHITE)
d.ellipse([CX - R_IN, CY - R_IN, CX + R_IN, CY + R_IN], fill=WAZE_AMBER)
# Road baseline + hump bump
base_y = CY + int(R_IN * 0.30)
d.rounded_rectangle([CX - int(R_IN * 0.68), base_y - 10, CX + int(R_IN * 0.68), base_y + 12], radius=8, fill=WAZE_NAVY)
d.pieslice([CX - int(R_IN * 0.48), base_y - int(R_IN * 0.52), CX + int(R_IN * 0.48), base_y + int(R_IN * 0.48)], 180, 360, fill=WAZE_NAVY)
save_variants(img, "speed_bump")

# (D) Mini-Roundabout: UK blue circle + white ring with 3 clockwise arrows
img, d = new_pin_canvas()
d.ellipse([CX - R_OUT, CY - R_OUT, CX + R_OUT, CY + R_OUT], fill=WAZE_NAVY)
d.ellipse([CX - R_MID, CY - R_MID, CX + R_MID, CY + R_MID], fill=WAZE_WHITE)
d.ellipse([CX - R_IN, CY - R_IN, CX + R_IN, CY + R_IN], fill=WAZE_BLUE)
ring_r = int(R_IN * 0.54)
for deg_start in (15, 135, 255):
    d.arc([CX - ring_r, CY - ring_r, CX + ring_r, CY + ring_r], deg_start, deg_start + 80, fill=WAZE_WHITE, width=22)
    ang = math.radians(deg_start + 85)
    tx, ty = CX + ring_r * math.cos(ang), CY + ring_r * math.sin(ang)
    # Small arrowhead pointing clockwise
    a1, a2, a3 = ang + 0.15, ang - 0.32, ang - 0.32
    pts = [
        (CX + ring_r * math.cos(a1), CY + ring_r * math.sin(a1)),
        (CX + (ring_r + 22) * math.cos(a2), CY + (ring_r + 22) * math.sin(a2)),
        (CX + (ring_r - 22) * math.cos(a3), CY + (ring_r - 22) * math.sin(a3)),
    ]
    d.polygon(pts, fill=WAZE_WHITE)
save_variants(img, "mini_roundabout")

# --- 2. Build unified assets/osm_features.db ---
db_path = os.path.join(ASSETS, "osm_features.db")
if os.path.exists(db_path):
    os.remove(db_path)

conn = sqlite3.connect(db_path)
cur = conn.cursor()
cur.execute("CREATE TABLE road_features (id INTEGER PRIMARY KEY, type INTEGER NOT NULL, lat_e6 INTEGER NOT NULL, lon_e6 INTEGER NOT NULL);")

# Type 1: Import Stop Signs directly from existing stop_signs.db (instant!)
old_db = os.path.join(ASSETS, "stop_signs.db")
if os.path.exists(old_db):
    oc = sqlite3.connect(old_db)
    rows = [(r[0], 1, r[1], r[2]) for r in oc.execute("SELECT id, lat_e6, lon_e6 FROM stop_signs")]
    oc.close()
    cur.executemany("INSERT OR IGNORE INTO road_features VALUES (?, ?, ?, ?)", rows)
    conn.commit()
    print(f"Type 1 (Stop Signs): imported {len(rows)} rows from stop_signs.db")

ENDPOINTS = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.kumi.systems/api/interpreter",
    "https://maps.mail.ru/osm/tools/overpass/api/interpreter",
]

QUERIES = [
    (2, "Bus Gates / Traps", '[out:json][timeout:180];area["ISO3166-1"="GB"][admin_level=2]->.uk;(node["barrier"="bus_trap"](area.uk);node["bus"="yes"]["motor_vehicle"="no"](area.uk);way["bus"="yes"]["motor_vehicle"="no"]["highway"](area.uk););out center qt;'),
    (3, "Zebra Crossings",   '[out:json][timeout:180];area["ISO3166-1"="GB"][admin_level=2]->.uk;node["highway"="crossing"]["crossing"="zebra"](area.uk);out skel qt;'),
    (4, "Speed Bumps",       '[out:json][timeout:180];area["ISO3166-1"="GB"][admin_level=2]->.uk;node["traffic_calming"~"^(bump|hump|table|cushion)$"](area.uk);out skel qt;'),
    (5, "Mini-Roundabouts",  '[out:json][timeout:180];area["ISO3166-1"="GB"][admin_level=2]->.uk;node["highway"="mini_roundabout"](area.uk);out skel qt;'),
]

for type_id, label, q in QUERIES:
    data = urllib.parse.urlencode({"data": q}).encode("utf-8")
    resp = None
    for url in ENDPOINTS:
        try:
            print(f"Fetching {label} from {url} ...")
            req = urllib.request.Request(url, data=data, headers={"User-Agent": "WazeUKRoadFeatures/1.0"})
            with urllib.request.urlopen(req, timeout=180) as r:
                resp = json.loads(r.read().decode("utf-8"))
            break
        except Exception as e:
            print(f"  Mirror failed ({e}), trying next...")
            time.sleep(2)
    if not resp:
        print(f"WARNING: Could not fetch {label}, skipping.")
        continue
    rows = []
    for el in resp.get("elements", []):
        lat = el.get("lat") if "lat" in el else el.get("center", {}).get("lat")
        lon = el.get("lon") if "lon" in el else el.get("center", {}).get("lon")
        if lat is not None and lon is not None:
            # Offset way IDs by type_id*1e12 to prevent PK collisions with node IDs
            uid = int(el["id"]) + (type_id * 1_000_000_000_000)
            rows.append((uid, type_id, int(round(lat * 1_000_000)), int(round(lon * 1_000_000))))
    cur.executemany("INSERT OR IGNORE INTO road_features VALUES (?, ?, ?, ?)", rows)
    conn.commit()
    print(f"Type {type_id} ({label}): inserted {len(rows)} rows")
    time.sleep(3)

cur.execute("CREATE INDEX idx_type_lat_lon ON road_features(type, lat_e6, lon_e6);")
conn.commit()
total = cur.execute("SELECT COUNT(*) FROM road_features").fetchone()[0]
conn.close()
print(f"\nDONE! Saved {db_path} ({os.path.getsize(db_path)/1024/1024:.2f} MB), total rows = {total}")