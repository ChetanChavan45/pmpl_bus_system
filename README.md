# 🚌 PMPL / PMPML Bus Management System (MySQL)

This project is a **Bus Management System** developed using **MySQL**.  
It manages bus routes, buses, drivers, and ticket bookings for a city transport system.

---

## 📌 Project Description

The system helps to:
- Store and manage bus routes and distances
- Assign buses to routes
- Assign drivers to buses
- Book tickets for passengers
- Calculate route-wise revenue

This project demonstrates **real-world database design** using SQL.

---

## 🛠️ Technologies Used

- Database: MySQL
- Language: SQL
- Tool: MySQL Workbench / MySQL CLI

---

## 📂 Database Tables

### 1. Routes
- route_id (Primary Key)
- route_name
- start_point
- end_point
- distance_km

### 2. Buses
- bus_id (Primary Key)
- bus_number
- capacity
- route_id (Foreign Key)

### 3. Drivers
- driver_id (Primary Key)
- driver_name
- license_number
- phone_number
- bus_id (Foreign Key)

### 4. Tickets
- ticket_id (Primary Key)
- passenger_name
- bus_id (Foreign Key)
- route_id (Foreign Key)
- fare
- travel_date
- booking_time

---

## 🔗 Database Relationships

- One Route → Many Buses
- One Bus → One Driver
- One Bus → Many Tickets
- One Route → Many Tickets

---

## 📊 SQL Queries Included

- Bus and route details using JOIN
- Driver assigned to each bus
- Passenger ticket details
- Route-wise total revenue calculation

---

## ▶️ How to Run the Project

1. Install MySQL
2. Open MySQL Workbench
3. Create database:
   ```sql
   CREATE DATABASE pmpl_bus_db;
   USE pmpl_bus_db;
