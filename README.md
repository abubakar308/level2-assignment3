# 🚗 Vehicle Rental System – Database Design & SQL Queries

## 📌 Overview

This project demonstrates database design, ERD relationships, and SQL query skills using a **Vehicle Rental System**. It covers table design, business logic, and common SQL operations such as `JOIN`, `EXISTS`, `WHERE`, `GROUP BY`, and `HAVING`.

The goal is to show a clear understanding of:

* Relational database concepts
* Primary & foreign keys
* One-to-many and logical one-to-one relationships
* Writing clean, readable SQL queries

---

## 🎯 Objectives

* Design an ERD with **1-to-Many**, **Many-to-1**, and **logical 1-to-1** relationships
* Understand and apply **primary keys** and **foreign keys**
* Write SQL queries using:

  * `INNER JOIN`
  * `NOT EXISTS`
  * `WHERE`
  * `GROUP BY` and `HAVING`

---

## 🗂️ Database Tables

### 1️⃣ Users Table

Stores all system users (Admin & Customer).

**Fields:**

* `user_id` (PK)
* `name`
* `email` (UNIQUE)
* `password`
* `phone`
* `role` (Admin / Customer)

**Rules:**

* Each user has a unique email
* One user can make many bookings

---

### 2️⃣ Vehicles Table

Stores information about rental vehicles.

**Fields:**

* `vehicle_id` (PK)
* `name`
* `type` (car / bike / truck)
* `model`
* `registration_number` (UNIQUE)
* `rental_price_per_day`
* `status` (available / rented / maintenance)

**Rules:**

* Registration number must be unique
* One vehicle can appear in many bookings (over time)

---

### 3️⃣ Bookings Table

Connects users and vehicles.

**Fields:**

* `booking_id` (PK)
* `user_id` (FK → Users)
* `vehicle_id` (FK → Vehicles)
* `start_date`
* `end_date`
* `status` (pending / confirmed / completed / cancelled)
* `total_cost`

**Rules:**

* Each booking links **one user and one vehicle** (logical 1-to-1)
* A user can have many bookings
* A vehicle can have many bookings over time

---

## 🔗 ERD Relationships

* **One-to-Many:** Users → Bookings
* **Many-to-One:** Bookings → Vehicles
* **Logical One-to-One:** Each booking connects exactly one user and one vehicle

The ERD includes:

* Primary Keys (PK)
* Foreign Keys (FK)
* Relationship cardinality
* Status fields

---

## 🧠 Business Logic Supported

✔ Role-based users (Admin / Customer)
✔ Unique user emails
✔ Unique vehicle registration numbers
✔ Vehicle availability tracking
✔ Booking lifecycle (pending → confirmed → completed/cancelled)

---

## 🧪 SQL Queries

### Query 1: Booking Details with JOIN

Retrieve booking info with customer and vehicle names.

```sql
SELECT
  booking_Id,
  users.name AS customer_name,
  vehicles.name AS vehicle_name,
  start_date,
  end_date,
  bookings.status
FROM
  bookings
  JOIN users ON bookings.user_id = users.user_id
  JOIN vehicles ON bookings.vehicle_id = vehicles.vehicle_id;
```

---

### Query 2: Vehicles Never Booked (NOT EXISTS)

```sql
SELECT
  *
FROM
  vehicles
WHERE
  NOT EXISTS (
    SELECT
      vehicle_id
    FROM
      bookings
    WHERE
      bookings.vehicle_id = vehicles.vehicle_id
  )
    ORDER BY vehicle_id;
```

---

### Query 3: Available Vehicles by Type

```sql
SELECT
  *
FROM
  vehicles
WHERE
  status = 'available'
  AND type = 'car';

```

---

### Query 4: Vehicles with More Than 2 Bookings

```sql
SELECT
  vehicles.name AS vehicle_name,
  count(bookings.booking_id) AS total_bookings
FROM
  vehicles
  JOIN bookings ON bookings.vehicle_id = vehicles.vehicle_id
GROUP BY
  vehicles.name
HAVING
  2 < count(bookings.booking_id);
```

---

## 🎤 Viva / Theory Practice

### 1. Foreign Key

A foreign key is a column that links one table to another. It keeps data connected and prevents invalid records.

### 2. WHERE vs HAVING

* `WHERE` filters rows **before grouping**
* `HAVING` filters results **after grouping**

### 3. Primary Key

A primary key uniquely identifies each row. It must be **unique** and **not null**.

### 4. INNER JOIN vs LEFT JOIN

* `INNER JOIN` returns only matching rows
* `LEFT JOIN` returns all left-table rows, even if no match exists

---
