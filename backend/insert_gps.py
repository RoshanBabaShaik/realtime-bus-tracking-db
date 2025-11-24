from db_connection import get_db_connection
import random
import time
from datetime import datetime

db = get_db_connection()
cursor = db.cursor()

trip_id = 1
lat = 17.3850
lon = 78.4867

print("Starting GPS Simulation...")

try:
    for _ in range(20):
        lat += random.uniform(-0.0005, 0.0005)
        lon += random.uniform(-0.0005, 0.0005)
        speed = random.uniform(20, 60)
        current_time = datetime.now()

        query = "INSERT INTO gps_logs (trip_id, latitude, longitude, speed, timestamp) VALUES (%s, %s, %s, %s, %s)"
        values = (trip_id, lat, lon, speed, current_time)
        
        cursor.execute(query, values)
        db.commit()
        
        print(f"Log added: Lat {lat:.4f}, Lon {lon:.4f}, Speed {speed:.1f}")
        time.sleep(1)

except Exception as e:
    print("Error:", e)

finally:
    cursor.close()
    db.close()
    print("Simulation finished.")