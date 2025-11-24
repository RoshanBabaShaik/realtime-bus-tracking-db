USE tracking;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE gps_logs;
TRUNCATE TABLE trips;
TRUNCATE TABLE vehicles;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO users (name, phone, role) VALUES 
('Roshan Baba', '7569444988', 'driver'),
('Ramesh Kumar', '9876543210', 'driver'),
('Siva Reddy', '9123456789', 'driver'),
('GITAM Admin', '0891-23456', 'admin'),
('Anitha Rao', '8888888888', 'passenger'),
('Karthik B', '7777777777', 'passenger'),
('Suresh Bus Driver', '9900990099', 'driver');

INSERT INTO vehicles (vehicle_number, model, driver_id) VALUES 
('AP39-GT-5555', 'Toyota Innova', 1),  
('AP16-Z-1001', 'College Bus A', 7),  
('TS09-UB-2020', 'Swift Dzire Taxi', 2),
('AP37-TB-4040', 'Mahindra Scorpio', 3);

INSERT INTO trips (vehicle_id, start_time, end_time, start_location, end_location) 
VALUES (1, NOW(), NULL, 'Guntur', 'Vijayawada');

INSERT INTO trips (vehicle_id, start_time, end_time, start_location, end_location) 
VALUES (2, NOW(), NULL, 'Vizag City', 'GITAM Campus');

INSERT INTO trips (vehicle_id, start_time, end_time, start_location, end_location) 
VALUES (3, '2025-10-20 08:00:00', '2025-10-20 12:00:00', 'Hyderabad', 'Warangal');

INSERT INTO trips (vehicle_id, start_time, end_time, start_location, end_location) 
VALUES (1, '2025-10-19 18:00:00', '2025-10-19 19:30:00', 'Guntur Market', 'Autonagar');

INSERT INTO gps_logs (trip_id, latitude, longitude, speed, timestamp) VALUES 
(3, 17.4065, 78.4772, 45.5, '2025-10-20 08:10:00'),
(3, 17.4500, 78.5000, 60.2, '2025-10-20 08:30:00'),
(3, 17.5000, 78.6000, 75.0, '2025-10-20 09:00:00'),
(3, 17.6000, 78.7000, 80.5, '2025-10-20 09:45:00'),
(3, 17.9689, 79.5941, 10.0, '2025-10-20 11:55:00');
