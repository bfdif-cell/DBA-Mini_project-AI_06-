
USE hotel_booking_db;


-- 1. HOTEL


INSERT INTO HOTEL
(hotel_id, hotel_name, address, phone, email, star_rating, city)
VALUES
(1, 'Atlas Garden Hotel', '12 Rue Didouche Mourad', '213555000001', 'atlasgarden.dz@gmail.com', 4, 'Algiers'),
(2, 'Oran Bay Hotel', '8 Boulevard de la Soummam', '213655000002', 'oranbay.hotel@gmail.com', 4, 'Oran'),
(3, 'Cirta Palace Hotel', '21 Avenue Aouati Mostefa', '213755000003', 'cirtapalace.dz@gmail.com', 5, 'Constantine'),
(4, 'Sahara Pearl Hotel', '5 Rue Emir Abdelkader', '213555000004', 'saharapearl.dz@gmail.com', 3, 'Ghardaia'),
(5, 'Cap Bon Hotel', '17 Boulevard de la Plage', '213655000005', 'capbon.hotel@gmail.com', 4, 'Annaba'),
(6, 'El Djazair Grand Hotel', '24 Avenue des Freres Bouadou', '213755000006', 'eldjazair.grand@gmail.com', 5, 'Algiers'),
(7, 'Tlemcen Royal Hotel', '6 Rue Abou Ishak', '213555000007', 'tlemcenroyal.dz@gmail.com', 4, 'Tlemcen'),
(8, 'Bejaia Coast Hotel', '15 Boulevard de la Soummam', '213655000008', 'bejaia.coast@gmail.com', 3, 'Bejaia'),
(9, 'Aurassi View Hotel', '1 Avenue du 1er Novembre', '213755000009', 'aurassi.view@gmail.com', 5, 'Algiers'),
(10, 'Constantine Bridge Hotel', '9 Rue Larbi Ben M''Hidi', '213555000010', 'constantinebridge@gmail.com', 4, 'Constantine'),
(11, 'Hoggar Desert Hotel', 'Route de l''Assekrem', '213655000011', 'hoggar.desert@gmail.com', 3, 'Tamanrasset'),
(12, 'Tipaza Marina Hotel', '3 Rue du Port', '213755000012', 'tipaza.marina@gmail.com', 4, 'Tipaza'),
(13, 'Setif Park Hotel', '18 Avenue de l''ALN', '213555000013', 'setifpark.hotel@gmail.com', 3, 'Setif'),
(14, 'Annaba Riviera Hotel', '7 Boulevard Sidi Achour', '213655000014', 'annaba.riviera@gmail.com', 4, 'Annaba'),
(15, 'Ghardaia Oasis Hotel', '10 Rue du M''Zab', '213755000015', 'ghardaia.oasis@gmail.com', 3, 'Ghardaia');



-- 2. CUSTOMER


INSERT INTO CUSTOMER
(customer_id, full_name, email, phone, address)
VALUES
(1, 'Amine Benaissa', 'amine.benaissa@gmail.com', '213566000001', '10 Rue des Jardins, Algiers, Algeria'),
(2, 'Lina Mansouri', 'lina.mansouri@gmail.com', '213666000002', '11 Rue des Jardins, Oran, Algeria'),
(3, 'Yacine Khelifi', 'yacine.khelifi@gmail.com', '213766000003', '12 Rue des Jardins, Constantine, Algeria'),
(4, 'Meriem Bouzid', 'meriem.bouzid@gmail.com', '213566000004', '13 Rue des Jardins, Blida, Algeria'),
(5, 'Samir Rahmani', 'samir.rahmani@gmail.com', '213666000005', '14 Rue des Jardins, Setif, Algeria'),
(6, 'Ines Haddad', 'ines.haddad@gmail.com', '213766000006', '15 Rue des Jardins, Annaba, Algeria'),
(7, 'Rayan Saidi', 'rayan.saidi@gmail.com', '213566000007', '16 Rue des Jardins, Tlemcen, Algeria'),
(8, 'Nour Cherif', 'nour.cherif@gmail.com', '213666000008', '17 Rue des Jardins, Bejaia, Algeria'),
(9, 'Karim Amrani', 'karim.amrani@gmail.com', '213766000009', '18 Rue des Jardins, Batna, Algeria'),
(10, 'Maya Belkacem', 'maya.belkacem@gmail.com', '213566000010', '19 Rue des Jardins, Tipaza, Algeria'),
(11, 'Walid Meziane', 'walid.meziane@gmail.com', '213666000011', '20 Rue des Jardins, Jijel, Algeria'),
(12, 'Sara Tahar', 'sara.tahar@gmail.com', '213766000012', '21 Rue des Jardins, Tizi Ouzou, Algeria'),
(13, 'Adel Brahimi', 'adel.brahimi@gmail.com', '213566000013', '22 Rue des Jardins, Boumerdes, Algeria'),
(14, 'Lamia Zerrouki', 'lamia.zerrouki@gmail.com', '213666000014', '23 Rue des Jardins, Mostaganem, Algeria'),
(15, 'Ilyes Benali', 'ilyes.benali@gmail.com', '213766000015', '24 Rue des Jardins, Skikda, Algeria');



-- 3. ROOM_TYPE


INSERT INTO ROOM_TYPE
(type_id, hotel_id, type_name, description, price_per_night, capacity)
VALUES
(1, 1, 'Single', 'Single room with standard hotel amenities', 6500, 1),
(2, 2, 'Double', 'Double room with standard hotel amenities', 8200, 2),
(3, 3, 'Twin', 'Twin room with standard hotel amenities', 10500, 2),
(4, 4, 'Family', 'Family room with standard hotel amenities', 7200, 3),
(5, 5, 'Deluxe', 'Deluxe room with standard hotel amenities', 9000, 2),
(6, 6, 'Suite', 'Suite room with standard hotel amenities', 11500, 4),
(7, 7, 'Single', 'Single room with standard hotel amenities', 6800, 1),
(8, 8, 'Double', 'Double room with standard hotel amenities', 8700, 2),
(9, 9, 'Family', 'Family room with standard hotel amenities', 12000, 3),
(10, 10, 'Twin', 'Twin room with standard hotel amenities', 7500, 2),
(11, 11, 'Deluxe', 'Deluxe room with standard hotel amenities', 9500, 3),
(12, 12, 'Suite', 'Suite room with standard hotel amenities', 13000, 4),
(13, 13, 'Single', 'Single room with standard hotel amenities', 7000, 1),
(14, 14, 'Double', 'Double room with standard hotel amenities', 8800, 2),
(15, 15, 'Family', 'Family room with standard hotel amenities', 11000, 3);



-- 4. ROOM


INSERT INTO ROOM
(room_id, hotel_id, type_id, room_number, floor, room_status)
VALUES
(1, 1, 1, '101', 1, 'ACTIVE'),
(2, 2, 2, '102', 2, 'ACTIVE'),
(3, 3, 3, '103', 3, 'ACTIVE'),
(4, 4, 4, '104', 1, 'UNDER_MAINTENANCE'),
(5, 5, 5, '105', 2, 'ACTIVE'),
(6, 6, 6, '201', 3, 'ACTIVE'),
(7, 7, 7, '202', 1, 'ACTIVE'),
(8, 8, 8, '203', 2, 'ACTIVE'),
(9, 9, 9, '204', 3, 'INACTIVE'),
(10, 10, 10, '205', 1, 'ACTIVE'),
(11, 11, 11, '301', 2, 'ACTIVE'),
(12, 12, 12, '302', 3, 'ACTIVE'),
(13, 13, 13, '303', 1, 'ACTIVE'),
(14, 14, 14, '304', 2, 'ACTIVE'),
(15, 15, 15, '305', 3, 'ACTIVE');


-- 5. EMPLOYEE


INSERT INTO EMPLOYEE
(employee_id, hotel_id, full_name, email, phone, job_title, hire_date)
VALUES
(1, 1, 'Nabil Kaci', 'nabil.kaci1@gmail.com', '213577000001', 'Receptionist', '2022-01-15'),
(2, 2, 'Rania Mebarki', 'rania.mebarki2@gmail.com', '213677000002', 'Receptionist', '2023-02-15'),
(3, 3, 'Sofiane Ait Ali', 'sofiane.aitali3@gmail.com', '213777000003', 'Receptionist', '2024-03-15'),
(4, 4, 'Dounia Benyahia', 'dounia.benyahia4@gmail.com', '213577000004', 'Receptionist', '2025-04-15'),
(5, 5, 'Bilal Cherif', 'bilal.cherif5@gmail.com', '213677000005', 'Receptionist', '2022-05-15'),
(6, 6, 'Nabil Boudiaf', 'nabil.boudiaf6@gmail.com', '213777000006', 'Manager', '2023-06-15'),
(7, 7, 'Rania Saadi', 'rania.saadi7@gmail.com', '213577000007', 'Manager', '2024-07-15'),
(8, 8, 'Sofiane Rahmani', 'sofiane.rahmani8@gmail.com', '213677000008', 'Manager', '2025-08-15'),
(9, 9, 'Dounia Belkacem', 'dounia.belkacem9@gmail.com', '213777000009', 'Manager', '2022-09-15'),
(10, 10, 'Bilal Haddad', 'bilal.haddad10@gmail.com', '213577000010', 'Manager', '2023-10-15'),
(11, 11, 'Nabil Amrani', 'nabil.amrani11@gmail.com', '213677000011', 'Accountant', '2024-11-15'),
(12, 12, 'Rania Khelifi', 'rania.khelifi12@gmail.com', '213777000012', 'Accountant', '2025-12-15'),
(13, 13, 'Sofiane Mansouri', 'sofiane.mansouri13@gmail.com', '213577000013', 'Accountant', '2022-01-15'),
(14, 14, 'Dounia Bouzid', 'dounia.bouzid14@gmail.com', '213677000014', 'Accountant', '2023-02-15'),
(15, 15, 'Bilal Zerrouki', 'bilal.zerrouki15@gmail.com', '213777000015', 'Accountant', '2024-03-15');



-- 6. RESERVATION


INSERT INTO RESERVATION
(reservation_id, customer_id, room_id, employee_id, booking_date,
 check_in_date, check_out_date, number_of_guests,
 price_per_night, total_amount, reservation_status)
VALUES
(1, 1, 1, 1, '2025-12-16', '2026-01-05', '2026-01-06', 1, 6500, 6500, 'COMPLETED'),
(2, 2, 2, 2, '2026-01-15', '2026-02-05', '2026-02-07', 2, 8200, 16400, 'COMPLETED'),
(3, 3, 3, 3, '2026-02-11', '2026-03-05', '2026-03-08', 2, 10500, 31500, 'COMPLETED'),
(4, 4, 4, 4, '2026-03-13', '2026-04-05', '2026-04-09', 2, 7200, 28800, 'COMPLETED'),
(5, 5, 5, 5, '2026-04-11', '2026-05-05', '2026-05-06', 2, 9000, 9000, 'COMPLETED'),
(6, 6, 6, 6, '2026-05-11', '2026-06-05', '2026-06-07', 2, 11500, 23000, 'COMPLETED'),
(7, 7, 7, 7, '2026-06-09', '2026-07-05', '2026-07-08', 1, 6800, 20400, 'COMPLETED'),
(8, 8, 8, 8, '2026-07-09', '2026-08-05', '2026-08-09', 2, 8700, 34800, 'COMPLETED'),
(9, 9, 9, 9, '2026-08-08', '2026-09-05', '2026-09-06', 2, 12000, 12000, 'COMPLETED'),
(10, 10, 10, 10, '2026-09-06', '2026-10-05', '2026-10-07', 2, 7500, 15000, 'COMPLETED'),
(11, 11, 11, 11, '2025-12-06', '2026-01-05', '2026-01-08', 2, 9500, 28500, 'COMPLETED'),
(12, 12, 12, 12, '2026-01-05', '2026-02-05', '2026-02-09', 2, 13000, 52000, 'COMPLETED'),
(13, 13, 13, 13, '2026-02-01', '2026-03-05', '2026-03-06', 1, 7000, 7000, 'COMPLETED'),
(14, 14, 14, 14, '2026-03-03', '2026-04-05', '2026-04-07', 2, 8800, 17600, 'COMPLETED'),
(15, 15, 15, 15, '2026-04-01', '2026-05-05', '2026-05-08', 2, 11000, 33000, 'COMPLETED');



-- 7. PAYMENT


INSERT INTO PAYMENT
(payment_id, reservation_id, employee_id, amount,
 payment_date, payment_method, payment_status)
VALUES
(1, 1, 1, 6500, '2026-01-05', 'CASH', 'PAID'),
(2, 2, 2, 16400, '2026-02-05', 'CARD', 'PAID'),
(3, 3, 3, 31500, '2026-03-05', 'BANK_TRANSFER', 'PAID'),
(4, 4, 4, 28800, '2026-04-05', 'CASH', 'PAID'),
(5, 5, 5, 9000, '2026-05-05', 'CARD', 'PAID'),
(6, 6, 6, 23000, '2026-06-05', 'BANK_TRANSFER', 'PAID'),
(7, 7, 7, 20400, '2026-07-05', 'CASH', 'PAID'),
(8, 8, 8, 34800, '2026-08-05', 'CARD', 'PAID'),
(9, 9, 9, 12000, '2026-09-05', 'BANK_TRANSFER', 'PAID'),
(10, 10, 10, 15000, '2026-10-05', 'CASH', 'PAID'),
(11, 11, 11, 28500, '2026-01-05', 'CARD', 'PAID'),
(12, 12, 12, 52000, '2026-02-05', 'BANK_TRANSFER', 'PAID'),
(13, 13, 13, 7000, '2026-03-05', 'CASH', 'PAID'),
(14, 14, 14, 17600, '2026-04-05', 'CARD', 'PAID'),
(15, 15, 15, 33000, '2026-05-05', 'BANK_TRANSFER', 'PAID');





SELECT * FROM HOTEL;
SELECT * FROM CUSTOMER;
SELECT * FROM ROOM_TYPE;
SELECT * FROM ROOM;
SELECT * FROM EMPLOYEE;
SELECT * FROM RESERVATION;
SELECT * FROM PAYMENT;
