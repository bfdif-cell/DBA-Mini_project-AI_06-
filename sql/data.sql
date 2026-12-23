
USE Hotel_booking_db;

--  HOTEL

INSERT INTO Hotel
(hotel_id, hotel_name, address, phone, email, city, star_rating)
VALUES
(1, 'Hotel El Djazair', '24 Avenue Souidani Boudjemaa', '+21321312301', 'eldjazair@example.com', 'Algiers', 5),
(2, 'Hotel Cirta', '1 Avenue de la Republique', '+21331812302', 'cirta@example.com', 'Constantine', 4),
(3, 'Hotel Royal Oran', 'Boulevard de la Soummam', '+21341512303', 'royaloran@example.com', 'Oran', 4),
(4, 'Hotel Renaissance', 'Route de Sidi Yahia', '+21355912304', 'renaissance@example.com', 'Tlemcen', 5),
(5, 'Hotel Les Zianides', 'Centre Ville', '+21343212305', 'zianides@example.com', 'Tlemcen', 3),
(6, 'Hotel Saldae', 'Boulevard de la Soummam', '+21334912306', 'saldae@example.com', 'Bejaia', 3),
(7, 'Hotel Cirta Palace', 'Rue Didouche Mourad', '+21331812307', 'cirtapalace@example.com', 'Constantine', 3),
(8, 'Hotel Medina', 'Centre Ville', '+21329312308', 'medina@example.com', 'Ghardaia', 3),
(9, 'Hotel Sahara', 'Route de l Oasis', '+21329712309', 'sahara@example.com', 'Ouargla', 4),
(10, 'Hotel El Mountazah', 'Cap de Garde', '+21338412310', 'mountazah@example.com', 'Annaba', 4),
(11, 'Hotel Essalem', 'Boulevard de la Republique', '+21333212311', 'essalem@example.com', 'Setif', 3),
(12, 'Hotel Mzab', 'Avenue du 1er Novembre', '+21329312312', 'mzab@example.com', 'Ghardaia', 3),
(13, 'Hotel Timgad', 'Rue de Batna', '+21333312313', 'timgad@example.com', 'Batna', 3),
(14, 'Hotel El Bahia', 'Front de Mer', '+21341512314', 'elbahia@example.com', 'Oran', 4),
(15, 'Hotel Bejaia Coast', 'Boulevard Krim Belkacem', '+21334912315', 'bejaiacoast@example.com', 'Bejaia', 3);


-- CUSTOMER

INSERT INTO Customer
(customer_id, full_name, phone, email, address)
VALUES
(1, 'Amine Benali', '+213551111001', 'amine.benali@example.com', 'Algiers'),
(2, 'Sara Haddad', '+213551111002', 'sara.haddad@example.com', 'Oran'),
(3, 'Yacine Mansouri', '+213551111003', 'yacine.mansouri@example.com', 'Constantine'),
(4, 'Lina Bouzid', '+213551111004', 'lina.bouzid@example.com', 'Setif'),
(5, 'Karim Bensaid', '+213551111005', 'karim.bensaid@example.com', 'Tlemcen'),
(6, 'Nour Belkacem', '+213551111006', 'nour.belkacem@example.com', 'Bejaia'),
(7, 'Walid Merabet', '+213551111007', 'walid.merabet@example.com', 'Algiers'),
(8, 'Meriem Saadi', '+213551111008', 'meriem.saadi@example.com', 'Annaba'),
(9, 'Rayan Khelifi', '+213551111009', 'rayan.khelifi@example.com', 'Batna'),
(10, 'Imane Cherif', '+213551111010', 'imane.cherif@example.com', 'Oran'),
(11, 'Adel Hamdi', '+213551111011', 'adel.hamdi@example.com', 'Ghardaia'),
(12, 'Yasmine Rahmani', '+213551111012', 'yasmine.rahmani@example.com', 'Algiers'),
(13, 'Sofiane Amrani', '+213551111013', 'sofiane.amrani@example.com', 'Ouargla'),
(14, 'Aya Benyahia', '+213551111014', 'aya.benyahia@example.com', 'Tlemcen'),
(15, 'Mohamed Zerrouki', '+213551111015', 'mohamed.zerrouki@example.com', 'Setif');


-- ROOM TYPE

INSERT INTO Room_type
(type_id, hotel_id, type_name, description, price_per_night, capacity)
VALUES
(1, 1, 'Single', 'Comfortable room for one guest', 6000, 1),
(2, 2, 'Double', 'Standard double room', 8000, 2),
(3, 3, 'Twin', 'Room with two separate beds', 9500, 2),
(4, 4, 'Deluxe', 'Spacious deluxe room', 12000, 2),
(5, 5, 'Double', 'Standard room with city view', 7000, 2),
(6, 6, 'Family', 'Family room with extra space', 9000, 4),
(7, 7, 'Family', 'Family room for up to four guests', 11000, 4),
(8, 8, 'Single', 'Simple single room', 5000, 1),
(9, 9, 'Suite', 'Large suite with living area', 15000, 3),
(10, 10, 'Double', 'Double room near the coast', 6000, 2),
(11, 11, 'Standard', 'Standard room for two guests', 8000, 2),
(12, 12, 'Family', 'Family room with private bathroom', 10000, 4),
(13, 13, 'Deluxe', 'Deluxe room with modern facilities', 13000, 2),
(14, 14, 'Suite', 'Sea-view suite', 14000, 3),
(15, 15, 'Single', 'Economical single room', 5500, 1);


--  ROOM

INSERT INTO Room
(room_id, hotel_id, type_id, room_number, floor, room_status)
VALUES
(1, 1, 1, '101', 1, 'ACTIVE'),
(2, 2, 2, '201', 2, 'ACTIVE'),
(3, 3, 3, '301', 3, 'ACTIVE'),
(4, 4, 4, '401', 4, 'ACTIVE'),
(5, 5, 5, '102', 1, 'ACTIVE'),
(6, 6, 6, '202', 2, 'ACTIVE'),
(7, 7, 7, '302', 3, 'ACTIVE'),
(8, 8, 8, '103', 1, 'ACTIVE'),
(9, 9, 9, '501', 5, 'ACTIVE'),
(10, 10, 10, '203', 2, 'ACTIVE'),
(11, 11, 11, '204', 2, 'ACTIVE'),
(12, 12, 12, '303', 3, 'ACTIVE'),
(13, 13, 13, '402', 4, 'UNDER_MAINTENANCE'),
(14, 14, 14, '502', 5, 'ACTIVE'),
(15, 15, 15, '104', 1, 'INACTIVE');


--  EMPLOYEE

INSERT INTO Employee
(employee_id, hotel_id, full_name, phone, email, job_title, hire_date)
VALUES
(1, 1, 'Nabil Boudiaf', '+213661222001', 'nabil.boudiaf@example.com', 'Manager', '2020-03-15'),
(2, 2, 'Samira Kaci', '+213661222002', 'samira.kaci@example.com', 'Receptionist', '2021-06-10'),
(3, 3, 'Omar Benamar', '+213661222003', 'omar.benamar@example.com', 'Accountant', '2019-09-20'),
(4, 4, 'Leila Ait Ali', '+213661222004', 'leila.aitali@example.com', 'Manager', '2018-02-12'),
(5, 5, 'Rachid Amine', '+213661222005', 'rachid.amine@example.com', 'Receptionist', '2022-01-05'),
(6, 6, 'Khadidja Saidi', '+213661222006', 'khadidja.saidi@example.com', 'Accountant', '2020-11-18'),
(7, 7, 'Bilal Zerari', '+213661222007', 'bilal.zerari@example.com', 'Receptionist', '2023-04-02'),
(8, 8, 'Nadia Cherif', '+213661222008', 'nadia.cherif@example.com', 'Manager', '2019-07-14'),
(9, 9, 'Farid Mokhtar', '+213661222009', 'farid.mokhtar@example.com', 'Receptionist', '2021-10-22'),
(10, 10, 'Amel Benaissa', '+213661222010', 'amel.benaissa@example.com', 'Accountant', '2022-05-16'),
(11, 11, 'Hichem Saadi', '+213661222011', 'hichem.saadi@example.com', 'Receptionist', '2020-08-09'),
(12, 12, 'Djamila Khelifi', '+213661222012', 'djamila.khelifi@example.com', 'Manager', '2017-12-01'),
(13, 13, 'Sami Belhadj', '+213661222013', 'sami.belhadj@example.com', 'Accountant', '2021-03-25'),
(14, 14, 'Mourad Rahal', '+213661222014', 'mourad.rahal@example.com', 'Receptionist', '2023-02-11'),
(15, 15, 'Sabrina Bensalem', '+213661222015', 'sabrina.bensalem@example.com', 'Manager', '2019-05-30');


--  RESERVATION

INSERT INTO Reservation
(reservation_id, customer_id, room_id, employee_id, booking_date,
 check_in_date, check_out_date, number_of_guests,
 price_per_night, total_amount, reservation_status)
VALUES
(1, 1, 1, 1, '2026-01-05', '2026-01-10', '2026-01-13', 1, 6000, 18000, 'COMPLETED'),
(2, 2, 2, 2, '2026-01-28', '2026-02-05', '2026-02-07', 2, 8000, 16000, 'COMPLETED'),
(3, 3, 3, 3, '2026-03-01', '2026-03-10', '2026-03-14', 2, 9500, 38000, 'COMPLETED'),
(4, 4, 4, 4, '2026-03-25', '2026-04-02', '2026-04-05', 2, 12000, 36000, 'COMPLETED'),

(5, 5, 5, 5, '2026-12-20', '2026-12-28', '2026-12-30', 2, 7000, 14000, 'CONFIRMED'),
(6, 6, 6, 6, '2026-12-15', '2026-12-26', '2026-12-29', 3, 9000, 27000, 'CONFIRMED'),
(7, 7, 7, 7, '2026-12-18', '2027-01-05', '2027-01-08', 4, 11000, 33000, 'CONFIRMED'),
(8, 8, 8, 8, '2026-12-19', '2027-01-12', '2027-01-14', 1, 5000, 10000, 'CONFIRMED'),
(9, 9, 9, 9, '2026-12-20', '2027-02-01', '2027-02-04', 2, 15000, 45000, 'CONFIRMED'),

(10, 10, 10, 10, '2026-12-21', '2026-12-29', '2026-12-31', 2, 6000, 12000, 'PENDING'),
(11, 11, 11, 11, '2026-12-21', '2027-01-20', '2027-01-22', 2, 8000, 16000, 'PENDING'),
(12, 12, 12, 12, '2026-12-22', '2027-02-10', '2027-02-13', 3, 10000, 30000, 'PENDING'),

(13, 13, 13, 13, '2026-08-20', '2026-09-02', '2026-09-05', 2, 13000, 39000, 'CANCELLED'),
(14, 14, 14, 14, '2026-09-25', '2026-10-10', '2026-10-12', 2, 14000, 28000, 'CANCELLED'),
(15, 15, 15, 15, '2026-10-30', '2026-11-15', '2026-11-18', 1, 5500, 16500, 'CANCELLED');


--  PAYMENT

INSERT INTO Payment
(payment_id, reservation_id, employee_id, amount,
 payment_date, payment_method, payment_status)
VALUES

(1, 1, 1, 18000, '2026-01-05', 'CASH', 'PAID'),
(2, 2, 2, 16000, '2026-01-28', 'CARD', 'PAID'),
(3, 3, 3, 38000, '2026-03-01', 'BANK_TRANSFER', 'PAID'),
(4, 4, 4, 36000, '2026-03-25', 'CARD', 'PAID'),
(5, 5, 5, 14000, '2026-12-20', 'CASH', 'PAID'),

(6, 6, 6, 9000, '2026-12-15', 'CASH', 'PARTIAL'),
(7, 7, 7, 15000, '2026-12-18', 'CARD', 'PARTIAL'),
(8, 8, 8, 4000, '2026-12-19', 'CASH', 'PARTIAL'),
(9, 9, 9, 10000, '2026-12-20', 'BANK_TRANSFER', 'PARTIAL'),

(10, 10, 10, 0, '2026-12-21', NULL, 'UNPAID'),
(11, 11, 11, 0, '2026-12-21', NULL, 'UNPAID'),
(12, 12, 12, 0, '2026-12-22', NULL, 'UNPAID');


-- DATA VERIFICATION

SELECT * FROM Hotel;

SELECT * FROM Customer;

SELECT * FROM Room_type;

SELECT * FROM Room;

SELECT * FROM Employee;

SELECT * FROM Reservation;

SELECT * FROM Payment;
