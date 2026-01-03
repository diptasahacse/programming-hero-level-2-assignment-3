# Vehicle Rental System – SQL Queries

**Database Name:** `vehicle_rental_system`

## Tables

* `users`
* `vehicles`
* `bookings`

## Relationships

* **One to Many:** `users → bookings`
* **Many to One:** `bookings → vehicles`

---

## Query 1: JOIN

**Retrieve booking information along with customer name and vehicle name**

### Concepts Used

* `INNER JOIN`
* Table Aliases

### Final Query

```sql
SELECT b.booking_id,
       u.name AS customer_name,
       v.name AS vehicle_name,
       b.start_date,
       b.end_date,
       b.status
FROM bookings AS b
JOIN users AS u USING (user_id)
JOIN vehicles AS v USING (vehicle_id);
```

### Explanation

**Step 1: Show only booking information**

```sql
SELECT b.booking_id, b.start_date, b.end_date, b.status
FROM bookings AS b;
```

This query retrieves all booking-related data from the `bookings` table using an alias (`b`).

**Step 2: Show booking information with customer name**

```sql
SELECT b.booking_id, b.start_date, b.end_date, b.status,
       u.name AS customer_name
FROM bookings AS b
JOIN users AS u USING (user_id);
```

The `bookings` table only stores `user_id`. To get the customer name, we join the `users` table.

* `USING(user_id)` is a shortcut for `ON bookings.user_id = users.user_id`
* It can be used when both tables have the same column name

**Step 3: Show booking information with customer name and vehicle name**
To also display vehicle details, we join the `vehicles` table using `vehicle_id`.

---

## Query 2: EXISTS

**Find all vehicles that have never been booked**

### Concepts Used

* `NOT EXISTS`
* Subquery

### Query

```sql
SELECT *
FROM vehicles AS v
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings AS b
    WHERE b.vehicle_id = v.vehicle_id
);
```

### Explanation

* `EXISTS` checks whether a subquery returns at least one row
* The subquery searches for bookings related to a specific vehicle
* `NOT EXISTS` ensures we only get vehicles that have **no matching bookings**

---

## Query 3: WHERE

**Retrieve all available vehicles of a specific type (e.g., cars)**

### Concepts Used

* `SELECT`
* `WHERE`

### Query

```sql
SELECT *
FROM vehicles
WHERE type = 'car'
  AND status = 'available';
```

### Explanation

This query filters vehicles based on two conditions:

* Vehicle type must be `car`
* Vehicle status must be `available`

Only rows matching **both conditions** are returned.

---

## Query 4: GROUP BY and HAVING

**Find the total number of bookings for each vehicle and display only those with more than 2 bookings**

### Concepts Used

* `GROUP BY`
* `HAVING`
* `COUNT()`

### Final Query

```sql
SELECT v.name AS vehicle_name,
       COUNT(*) AS total_bookings
FROM bookings AS b
JOIN vehicles AS v USING (vehicle_id)
GROUP BY v.name
HAVING COUNT(*) > 2;
```

### Explanation

**Step 1: Join bookings and vehicles**

```sql
SELECT *
FROM bookings
JOIN vehicles USING (vehicle_id);
```

This creates a combined dataset of bookings and their related vehicles.

**Step 2: Group by vehicle name and count bookings**

```sql
SELECT v.name AS vehicle_name, COUNT(*) AS total_bookings
FROM bookings
JOIN vehicles USING (vehicle_id)
GROUP BY v.name;
```

This returns the total number of bookings per vehicle.

**Step 3: Filter vehicles with more than 2 bookings**
The `HAVING` clause is used because filtering is applied **after aggregation**.

```sql
HAVING COUNT(*) > 2;
```
