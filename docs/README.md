# Realtime Bus Tracking System (Backend Logic)

A Python and MySQL-based system that simulates and tracks vehicle movements in real-time. This project focuses on database optimization, schema design, and efficient data handling.

## Tech Stack
* **Language:** Python (PyMySQL)
* **Database:** MySQL
* **Key Concepts:** Foreign Keys, Indexing, Database Triggers, Real-time Simulation.

## Project Architecture
1.  **Schema Design:** Normalized tables for `Users`, `Vehicles`, `Trips`, and `GPS_Logs`.
2.  **Simulation (`insert_gps.py`):** A Python script that acts as an IoT device, generating latitude/longitude coordinates with random noise and speed variations, pushing data to the DB every second.
3.  **Data Retrieval (`get_live_location.py`):** Fetches the latest coordinates efficiently using SQL sorting and limits.

## Database Features
* **Indexing:** Implemented `idx_trip_time` on `gps_logs` to ensure O(log n) retrieval speeds for high-volume log data.
* **Constraints:** Strict Foreign Key constraints to maintain data integrity between Trips and Vehicles.

## How to Run
1.  Import `schema.sql` into your MySQL database.
2.  Update `db_connection.py` with your MySQL credentials.
3.  Run the simulation:
    ```bash
    python insert_gps.py
    ```
4.  Fetch live data:
    ```bash
    python get_live_location.py
    ```