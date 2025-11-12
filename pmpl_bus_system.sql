CREATE DATABASE pmpl_bus_db;
USE pmpl_bus_db;
CREATE TABLE Routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    route_name VARCHAR(100),
    start_point VARCHAR(100),
    end_point VARCHAR(100),
    distance_km DECIMAL(5,2)
);

CREATE TABLE Buses (
    bus_id INT PRIMARY KEY AUTO_INCREMENT,
    bus_number VARCHAR(20),
    capacity INT,
    route_id INT,
    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100),
    license_number VARCHAR(50),
    phone_number VARCHAR(15),
    bus_id INT,
    FOREIGN KEY (bus_id) REFERENCES Buses(bus_id)
);


CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_name VARCHAR(100),
    bus_id INT,
    route_id INT,
    fare DECIMAL(6,2),
    travel_date DATE,
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bus_id) REFERENCES Buses(bus_id),
    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

SELECT b.bus_number, r.route_name, r.start_point, r.end_point
FROM Buses b
JOIN Routes r ON b.route_id = r.route_id;

SELECT d.driver_name, b.bus_number, r.route_name
FROM Drivers d
JOIN Buses b ON d.bus_id = b.bus_id
JOIN Routes r ON b.route_id = r.route_id;

SELECT t.passenger_name, t.travel_date, b.bus_number, r.route_name
FROM Tickets t
JOIN Buses b ON t.bus_id = b.bus_id
JOIN Routes r ON t.route_id = r.route_id
WHERE r.route_id = 1;


SELECT r.route_name, SUM(t.fare) AS total_revenue
FROM Tickets t
JOIN Routes r ON t.route_id = r.route_id
GROUP BY r.route_name;

INSERT INTO Routes (route_name, start_point, end_point, distance_km)
VALUES
('Swargate to Hinjewadi', 'Swargate', 'Hinjewadi', 18.5),
('Kothrud to Hadapsar', 'Kothrud Depot', 'Hadapsar Depot', 15.2),
('Nigdi to Pune Station', 'Nigdi', 'Pune Station', 22.8),
('Warje to Viman Nagar', 'Warje', 'Viman Nagar', 19.7);


INSERT INTO Buses (bus_number, capacity, route_id)
VALUES
('MH12 PMPL 101', 50, 1),
('MH12 PMPL 102', 45, 1),
('MH12 PMPL 201', 60, 2),
('MH12 PMPL 301', 55, 3),
('MH12 PMPL 401', 50, 4);


INSERT INTO Drivers (driver_name, license_number, phone_number, bus_id)
VALUES
('Ramesh Pawar', 'MH20L12345', '9876543210', 1),
('Suresh Patil', 'MH20L54321', '8765432109', 2),
('Vijay Shinde', 'MH20L67890', '9988776655', 3),
('Anil Jadhav', 'MH20L09876', '8877665544', 4),
('Rajesh Kale', 'MH20L11223', '7766554433', 5);

INSERT INTO Tickets (passenger_name, bus_id, route_id, fare, travel_date)
VALUES
('Chetan Chavan', 1, 1, 25.00, '2025-11-12'),
('Sneha Deshmukh', 1, 1, 25.00, '2025-11-12'),
('Rahul Patil', 3, 2, 20.00, '2025-11-12'),
('Ankita Joshi', 4, 3, 30.00, '2025-11-12'),
('Kiran Pawar', 5, 4, 28.00, '2025-11-12');




