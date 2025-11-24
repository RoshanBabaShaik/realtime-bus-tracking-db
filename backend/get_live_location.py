from db_connection import get_db_connection

db = get_db_connection()
cursor = db.cursor()

vehicle_id = 1

query = """
SELECT g.latitude, g.longitude, g.speed, g.timestamp
FROM gps_logs g
JOIN trips t ON g.trip_id = t.trip_id
WHERE t.vehicle_id = %s
ORDER BY g.timestamp DESC
LIMIT 1;
"""

cursor.execute(query, (vehicle_id,))
result = cursor.fetchone()

if result:
    print(f"--- LIVE TRACKING ---")
    print(f"Vehicle ID: {vehicle_id}")
    print(f"Latitude  : {result[0]}")
    print(f"Longitude : {result[1]}")
    print(f"Speed     : {result[2]} km/h")
    print(f"Time      : {result[3]}")
else:
    print("No active data found for this vehicle.")

cursor.close()
db.close()