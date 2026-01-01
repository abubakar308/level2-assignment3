
--query 1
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


--query 2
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




--query 3
SELECT
  *
FROM
  vehicles
WHERE
  status = 'available'
  AND type = 'car';



--query 4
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