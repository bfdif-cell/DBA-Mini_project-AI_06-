-- queries.sql : Q1-Q6 hotel side, Q7-Q12 booking side, then one transaction
USE Hotel_booking_db;

-- Q1. Rooms whose type costs more than 9000 DA per night, with hotel name.
-- Feature: selection + projection + joins
-- RA: pi_{room_number, type_name, price_per_night, hotel_name}
--       ( sigma_{price_per_night > 9000}(Room |x| Room_type |x| Hotel) )
SELECT rm.room_number, rt.type_name, rt.price_per_night, h.hotel_name
FROM Room rm
JOIN Room_type rt ON rm.type_id  = rt.type_id
JOIN Hotel h      ON rm.hotel_id = h.hotel_id
WHERE rt.price_per_night > 9000
ORDER BY rt.price_per_night DESC;

-- Q2. Cities that have at least 2 hotels, with their average star rating.
-- Feature: GROUP BY / HAVING
-- RA: sigma_{nb_hotels >= 2}
--       ( gamma_{city ; COUNT(hotel_id) -> nb_hotels, AVG(star_rating) -> avg_stars}(Hotel) )
SELECT city, COUNT(*) AS nb_hotels, AVG(star_rating) AS avg_stars
FROM Hotel
GROUP BY city
HAVING COUNT(*) >= 2
ORDER BY nb_hotels DESC;

-- Q3. Every hotel with its number of rooms (0 if none).
-- Feature: outer join
-- RA: gamma_{hotel_id, hotel_name ; COUNT(room_id) -> nb_rooms}
--       ( Hotel left-outer-join Room )
SELECT h.hotel_id, h.hotel_name, COUNT(rm.room_id) AS nb_rooms
FROM Hotel h
LEFT JOIN Room rm ON h.hotel_id = rm.hotel_id
GROUP BY h.hotel_id, h.hotel_name
ORDER BY nb_rooms DESC, h.hotel_id;

-- Q4. Room types more expensive than the average room type price.
-- Feature: subquery (scalar)
-- RA: sigma_{price_per_night > avg_price}
--       ( Room_type x gamma_{AVG(price_per_night) -> avg_price}(Room_type) )
SELECT type_id, type_name, price_per_night
FROM Room_type
WHERE price_per_night > (SELECT AVG(price_per_night) FROM Room_type)
ORDER BY price_per_night DESC;

-- Q5. Employees who work in a 5-star hotel.
-- Feature: subquery (IN)
-- RA: pi_{employee_id, full_name, job_title}
--       ( Employee |x| pi_{hotel_id}(sigma_{star_rating = 5}(Hotel)) )
SELECT employee_id, full_name, job_title
FROM Employee
WHERE hotel_id IN (SELECT hotel_id FROM Hotel WHERE star_rating = 5);

-- Q6. Hotels that have NO manager (staff management check).
-- Feature: outer join + IS NULL (anti-join)
-- RA: pi_{hotel_id, hotel_name, city}(Hotel)
--       - pi_{hotel_id, hotel_name, city}( Hotel |x| sigma_{job_title = 'Manager'}(Employee) )
SELECT h.hotel_id, h.hotel_name, h.city
FROM Hotel h
LEFT JOIN Employee e
       ON h.hotel_id = e.hotel_id
      AND e.job_title = 'Manager'
WHERE e.employee_id IS NULL
ORDER BY h.hotel_id;

-- Q7. Active reservations that still have money to pay, with the customer.
-- Feature: joins + computed column (extended projection)
-- RA: pi_{reservation_id, full_name, phone, total_amount, amount, total_amount - amount -> balance}
--       ( sigma_{reservation_status <> 'CANCELLED' AND amount < total_amount}
--           (Reservation |x| Customer |x|_{Reservation.reservation_id = Payment.reservation_id} Payment) )
SELECT r.reservation_id, c.full_name, c.phone,
       r.total_amount, p.amount AS paid, r.total_amount - p.amount AS balance
FROM Reservation r
JOIN Customer c ON r.customer_id = c.customer_id
JOIN Payment p  ON r.reservation_id = p.reservation_id
WHERE r.reservation_status <> 'CANCELLED'
  AND p.amount < r.total_amount
ORDER BY balance DESC, r.reservation_id;

-- Q8. Number of payments and money collected per payment method.
-- Feature: aggregation (COUNT, SUM)
-- RA: gamma_{payment_method ; COUNT(payment_id) -> nb_payments, SUM(amount) -> total_collected}
--       ( sigma_{amount > 0}(Payment) )
SELECT payment_method, COUNT(*) AS nb_payments, SUM(amount) AS total_collected
FROM Payment
WHERE amount > 0
GROUP BY payment_method
ORDER BY total_collected DESC;

-- Q9. Reservations that have no payment record.
-- Feature: NOT EXISTS
-- RA: Reservation |> Payment      (anti-join on reservation_id)
SELECT r.reservation_id, r.customer_id, r.check_in_date, r.reservation_status
FROM Reservation r
WHERE NOT EXISTS (SELECT 1 FROM Payment p
                  WHERE p.reservation_id = r.reservation_id)
ORDER BY r.reservation_id;

-- Q10. Reservations worth more than the average of reservations with the same status.
-- Feature: correlated subquery
-- RA: A = gamma_{reservation_status ; AVG(total_amount) -> avg_total}(Reservation)
--     pi_{reservation_id, reservation_status, total_amount}
--       ( sigma_{total_amount > avg_total}(Reservation |x| A) )
SELECT r.reservation_id, r.reservation_status, r.total_amount
FROM Reservation r
WHERE r.total_amount > (SELECT AVG(r2.total_amount)
                        FROM Reservation r2
                        WHERE r2.reservation_status = r.reservation_status)
ORDER BY r.reservation_status, r.total_amount DESC;

-- Q11. Customers who made a reservation but have never paid anything.
-- Feature: set difference (EXCEPT: MariaDB 10.3+ or MySQL 8.0.31+)
-- RA: pi_{customer_id, full_name}(Customer |x| Reservation)
--       - pi_{customer_id, full_name}
--           (Customer |x| Reservation |x| sigma_{amount > 0}(Payment))
SELECT c.customer_id, c.full_name
FROM Customer c
JOIN Reservation r ON c.customer_id = r.customer_id
EXCEPT
SELECT c.customer_id, c.full_name
FROM Customer c
JOIN Reservation r ON c.customer_id = r.customer_id
JOIN Payment p     ON r.reservation_id = p.reservation_id
WHERE p.amount > 0
ORDER BY 1;

-- Q12. Customers who have booked ALL the rooms of the 5-star hotels in Tlemcen.
-- Feature: division (double NOT EXISTS)
-- RA: D = pi_{room_id}(Room |x| sigma_{city = 'Tlemcen' AND star_rating = 5}(Hotel))
--     pi_{customer_id, full_name}
--       ( Customer |x| (pi_{customer_id, room_id}(Reservation) / D) )
SELECT c.customer_id, c.full_name
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM Room rm
    JOIN Hotel h ON rm.hotel_id = h.hotel_id
    WHERE h.city = 'Tlemcen' AND h.star_rating = 5
      AND NOT EXISTS (SELECT 1 FROM Reservation r
                      WHERE r.customer_id = c.customer_id
                        AND r.room_id = rm.room_id)
);

-- Transaction: book a room and record its deposit, all or nothing.
-- Run once, after the other results. If an insert fails, run ROLLBACK.
START TRANSACTION;

INSERT INTO Reservation
(customer_id, room_id, employee_id, booking_date, check_in_date,
 check_out_date, number_of_guests, price_per_night, total_amount,
 reservation_status)
VALUES (1, 1, 1, CURRENT_DATE, '2027-03-01', '2027-03-04',
        1, 6000, 18000, 'CONFIRMED');

INSERT INTO Payment
(reservation_id, employee_id, amount, payment_date,
 payment_method, payment_status)
VALUES (LAST_INSERT_ID(), 1, 5000, CURRENT_DATE, 'CASH', 'PARTIAL');

COMMIT;

SELECT * FROM Payment_details ORDER BY payment_id DESC LIMIT 1;
