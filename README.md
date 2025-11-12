# 🚌 PMPL Bus Management System (SQL Project)

A real-world database project based on **Pune Mahanagar Parivahan Mahamandal Ltd (PMPL)**.  
This project manages buses, routes, drivers, and passenger ticket bookings using SQL.

---

## 🎯 **Objective**
To design a relational database for the PMPL bus system that handles:
- Routes
- Bus assignments
- Driver details
- Passenger tickets

---

## 🧩 **Database Design**
The project contains **4 connected tables**:

1. **Routes** – Bus routes in Pune  
2. **Buses** – Bus details linked to a route  
3. **Drivers** – Driver details linked to a bus  
4. **Tickets** – Passenger booking data

---

## 🧱 **Schema Diagram**
Routes (1) ──< Buses (1) ──< Drivers
│
└──< Tickets
