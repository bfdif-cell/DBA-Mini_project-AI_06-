-- queries_booking_side.sql
-- Tables used: Reservation, Customer, Payment, Room, Hotel
USE Hotel_booking_db;

-- Q1. Active reservations that still have money to pay, with the customer.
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

-- Q2. Number of payments and money collected per payment method.
-- Feature: aggregation (COUNT, SUM)
-- RA: gamma_{payment_method ; COUNT(payment_id) -> nb_payments, SUM(amount) -> total_collected}
--       ( sigma_{amount > 0}(Payment) )
SELECT payment_method, COUNT(*) AS nb_payments, SUM(amount) AS total_collected
FROM Payment
WHERE amount > 0
GROUP BY payment_method
ORDER BY total_collected DESC;

-- Q3. Reservations that have no payment record.
-- Feature: NOT EXISTS
-- RA: Reservation |> Payment      (anti-join on reservation_id)
SELECT r.reservation_id, r.customer_id, r.check_in_date, r.reservation_status
FROM Reservation r
WHERE NOT EXISTS (SELECT 1 FROM Payment p
                  WHERE p.reservation_id = r.reservation_id)
ORDER BY r.reservation_id;

-- Q4. Reservations worth more than the average of reservations with the same status.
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

-- Q5. Customers who made a reservation but have never paid anything.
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

-- Q6. Customers who have booked ALL the rooms of the 5-star hotels in Tlemcen.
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
