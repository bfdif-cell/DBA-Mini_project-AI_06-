-- queries_hotel_side.sql  
-- Tables used: Hotel, Room, Room_type, Employee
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