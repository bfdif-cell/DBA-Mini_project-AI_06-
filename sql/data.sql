USE Hotel_booking_db;

--  HOTEL 

INSERT INTO Hotel
(hotel_id, hotel_name, address, phone, email, city, star_rating)
VALUES
(1, 'Hotel El Djazair', '24 Avenue Souidani Boudjemaa', '+21321001201', 'contact@eldjazair.dz', 'Algiers', 5),
(2, 'Hotel Cirta', '1 Place des Martyrs', '+21331001202', 'info@cirta.dz', 'Constantine', 4),
(3, 'Hotel Rym', 'Route de Sidi Fredj', '+21323001203', 'contact@rym.dz', 'Tipaza', 3),
(4, 'Hotel Royal Oran', '12 Boulevard de la Soummam', '+21341001204', 'info@royaloran.dz', 'Oran', 5),
(5, 'Hotel Les Zianides', '10 Avenue Yacoub', '+21343001205', 'contact@zianides.dz', 'Tlemcen', 4),
(6, 'Hotel Sahara', 'Rue Emir Abdelkader', '+21329001206', 'info@sahara.dz', 'Ghardaia', 3),
(7, 'Hotel Bejaia Bay', '8 Rue de la Liberte', '+21334001207', 'contact@bejaiabay.dz', 'Bejaia', 4),
(8, 'Hotel Numidia', '15 Avenue de lIndependance', '+21333001208', 'info@numidia.dz', 'Setif', 3),
(9, 'Hotel Tassili', 'Zone Touristique', '+21329001209', 'contact@tassili.dz', 'Djanet', 4),
(10, 'Hotel Annaba Palace', '6 Cours de la Revolution', '+21338001210', 'info@annabapalace.dz', 'Annaba', 5),
(11, 'Hotel El Mountazah', 'Cap de Garde', '+21338001211', 'contact@mountazah.dz', 'Annaba', 3),
(12, 'Hotel Timgad', '20 Rue Ben M Hidi', '+21333001212', 'info@timgad.dz', 'Batna', 3),
(13, 'Hotel Mzab', '5 Rue du Marche', '+21329001213', 'contact@mzab.dz', 'Ghardaia', 4),
(14, 'Hotel Bechar', '17 Boulevard Emir Abdelkader', '+21349001214', 'info@hotelbechar.dz', 'Bechar', 3),
(15, 'Hotel Cap Ivi', 'Route du Littoral', '+21335001215', 'contact@capivi.dz', 'Mostaganem', 4);


--  CUSTOMER 

INSERT INTO Customer
(customer_id, full_name, phone, email, address)
VALUES
(1, 'Amine Bensalem', '+213550100001', 'amine.bensalem@mail.dz', 'Hydra, Algiers'),
(2, 'Lina Haddad', '+213550100002', 'lina.haddad@mail.dz', 'El Khroub, Constantine'),
(3, 'Yacine Merabet', '+213550100003', 'yacine.merabet@mail.dz', 'Cherchell, Tipaza'),
(4, 'Sara Benali', '+213550100004', 'sara.benali@mail.dz', 'Bir El Djir, Oran'),
(5, 'Karim Bouzid', '+213550100005', 'karim.bouzid@mail.dz', 'Mansourah, Tlemcen'),
(6, 'Meriem Khelifi', '+213550100006', 'meriem.khelifi@mail.dz', 'Bounoura, Ghardaia'),
(7, 'Adel Rahmani', '+213550100007', 'adel.rahmani@mail.dz', 'Tichy, Bejaia'),
(8, 'Nour Belkacem', '+213550100008', 'nour.belkacem@mail.dz', 'Ain Arnat, Setif'),
(9, 'Sofiane Amrani', '+213550100009', 'sofiane.amrani@mail.dz', 'Djanet Centre, Djanet'),
(10, 'Dounia Cherif', '+213550100010', 'dounia.cherif@mail.dz', 'Seraidi, Annaba'),
(11, 'Bilal Saadi', '+213550100011', 'bilal.saadi@mail.dz', 'Annaba Centre, Annaba'),
(12, 'Rania Mansouri', '+213550100012', 'rania.mansouri@mail.dz', 'Batna Centre, Batna'),
(13, 'Nabil Zerrouki', '+213550100013', 'nabil.zerrouki@mail.dz', 'Metlili, Ghardaia'),
(14, 'Imene Boudiaf', '+213550100014', 'imene.boudiaf@mail.dz', 'Bechar Centre, Bechar'),
(15, 'Walid Ait Ali', '+213550100015', 'walid.aitali@mail.dz', 'Kharrouba, Mostaganem');


-- ROOM_TYPE

INSERT INTO Room_type
(type_id, hotel_id, type_name, description, price_per_night, capacity)
VALUES
(1, 1, 'Single', 'Comfortable room for one guest', 12000.00, 1),
(2, 2, 'Double', 'Room with one double bed', 15000.00, 2),
(3, 3, 'Twin', 'Room with two single beds', 13000.00, 2),
(4, 4, 'Suite', 'Spacious suite with separate sitting area', 28000.00, 3),
(5, 5, 'Double', 'Standard double room', 14000.00, 2),
(6, 6, 'Family', 'Family room with extra space', 18000.00, 4),
(7, 7, 'Sea View', 'Room overlooking the sea', 22000.00, 2),
(8, 8, 'Single', 'Simple room for one guest', 10000.00, 1),
(9, 9, 'Desert View', 'Room with desert landscape view', 20000.00, 2),
(10, 10, 'Suite', 'Premium suite with living area', 30000.00, 3),
(11, 11, 'Double', 'Double room near the coast', 16000.00, 2),
(12, 12, 'Twin', 'Twin room with two beds', 12500.00, 2),
(13, 13, 'Family', 'Family room for up to four guests', 19000.00, 4),
(14, 14, 'Single', 'Single room with private bathroom', 9000.00, 1),
(15, 15, 'Sea View', 'Sea view room with balcony', 21000.00, 2);


--  ROOM 

INSERT INTO Room
(room_id, hotel_id, type_id, room_number, floor, room_status)
VALUES
(1, 1, 1, '101', 1, 'ACTIVE'),
(2, 2, 2, '102', 1, 'ACTIVE'),
(3, 3, 3, '103', 1, 'ACTIVE'),
(4, 4, 4, '104', 1, 'UNDER_MAINTENANCE'),
(5, 5, 5, '105', 1, 'ACTIVE'),
(6, 6, 6, '201', 2, 'ACTIVE'),
(7, 7, 7, '202', 2, 'ACTIVE'),
(8, 8, 8, '203', 2, 'ACTIVE'),
(9, 9, 9, '204', 2, 'INACTIVE'),
(10, 10, 10, '205', 2, 'ACTIVE'),
(11, 11, 11, '301', 3, 'ACTIVE'),
(12, 12, 12, '302', 3, 'ACTIVE'),
(13, 13, 13, '303', 3, 'ACTIVE'),
(14, 14, 14, '304', 3, 'ACTIVE'),
(15, 15, 15, '305', 3, 'ACTIVE');


--  EMPLOYEE 

INSERT INTO Employee
(employee_id, hotel_id, full_name, phone, email, job_title, hire_date)
VALUES
(1, 1, 'Nadia Kaci', '+213660200001', 'nadia.kaci@eldjazair.dz', 'Receptionist', '2022-03-10'),
(2, 2, 'Samir Mebarki', '+213660200002', 'samir.mebarki@cirta.dz', 'Manager', '2021-06-15'),
(3, 3, 'Amel Benyahia', '+213660200003', 'amel.benyahia@rym.dz', 'Receptionist', '2023-01-20'),
(4, 4, 'Rachid Cherif', '+213660200004', 'rachid.cherif@royaloran.dz', 'Accountant', '2020-11-05'),
(5, 5, 'Yasmine Boudiaf', '+213660200005', 'yasmine.boudiaf@zianides.dz', 'Receptionist', '2022-09-12'),
(6, 6, 'Farid Saadi', '+213660200006', 'farid.saadi@sahara.dz', 'Manager', '2019-04-18'),
(7, 7, 'Mouna Rahmani', '+213660200007', 'mouna.rahmani@bejaiabay.dz', 'Receptionist', '2023-05-22'),
(8, 8, 'Ilyes Belkacem', '+213660200008', 'ilyes.belkacem@numidia.dz', 'Accountant', '2021-02-14'),
(9, 9, 'Kenza Amrani', '+213660200009', 'kenza.amrani@tassili.dz', 'Receptionist', '2022-07-01'),
(10, 10, 'Hichem Mansouri', '+213660200010', 'hichem.mansouri@annabapalace.dz', 'Manager', '2018-12-03'),
(11, 11, 'Sabrina Zerrouki', '+213660200011', 'sabrina.zerrouki@mountazah.dz', 'Receptionist', '2024-01-08'),
(12, 12, 'Mehdi Haddad', '+213660200012', 'mehdi.haddad@timgad.dz', 'Accountant', '2020-08-25'),
(13, 13, 'Lamia Bouzid', '+213660200013', 'lamia.bouzid@mzab.dz', 'Receptionist', '2021-10-11'),
(14, 14, 'Anis Merabet', '+213660200014', 'anis.merabet@hotelbechar.dz', 'Manager', '2019-05-30'),
(15, 15, 'Chaima Ait Ali', '+213660200015', 'chaima.aitali@capivi.dz', 'Receptionist', '2023-08-16');


--  RESERVATION 
-- total_amount = price_per_night * number of nights

INSERT INTO Reservation
(reservation_id, customer_id, room_id, employee_id, booking_date,
 check_in_date, check_out_date, number_of_guests, price_per_night,
 total_amount, reservation_status)
VALUES
(1, 1, 1, 1, '2026-01-02', '2026-01-10', '2026-01-12', 1, 12000.00, 24000.00, 'COMPLETED'),
(2, 2, 2, 2, '2026-02-01', '2026-02-10', '2026-02-13', 2, 15000.00, 45000.00, 'COMPLETED'),
(3, 3, 3, 3, '2026-02-15', '2026-02-20', '2026-02-22', 2, 13000.00, 26000.00, 'COMPLETED'),
(4, 4, 4, 4, '2026-03-01', '2026-03-05', '2026-03-08', 3, 28000.00, 84000.00, 'COMPLETED'),
(5, 5, 5, 5, '2026-03-12', '2026-03-20', '2026-03-22', 2, 14000.00, 28000.00, 'COMPLETED'),
(6, 6, 6, 6, '2026-04-02', '2026-04-10', '2026-04-14', 4, 18000.00, 72000.00, 'COMPLETED'),
(7, 7, 7, 7, '2026-04-18', '2026-04-22', '2026-04-25', 2, 22000.00, 66000.00, 'COMPLETED'),
(8, 8, 8, 8, '2026-05-01', '2026-05-07', '2026-05-09', 1, 10000.00, 20000.00, 'COMPLETED'),
(9, 9, 9, 9, '2026-05-15', '2026-05-20', '2026-05-23', 2, 20000.00, 60000.00, 'COMPLETED'),
(10, 10, 10, 10, '2026-06-01', '2026-06-05', '2026-06-08', 3, 30000.00, 90000.00, 'COMPLETED'),
(11, 11, 11, 11, '2026-06-20', '2026-06-25', '2026-06-27', 2, 16000.00, 32000.00, 'COMPLETED'),
(12, 12, 12, 12, '2026-07-02', '2026-07-10', '2026-07-12', 2, 12500.00, 25000.00, 'COMPLETED'),
(13, 13, 13, 13, '2026-08-01', '2026-08-08', '2026-08-11', 4, 19000.00, 57000.00, 'COMPLETED'),
(14, 14, 14, 14, '2026-09-05', '2026-09-10', '2026-09-12', 1, 9000.00, 18000.00, 'COMPLETED'),
(15, 15, 15, 15, '2026-10-01', '2026-10-05', '2026-10-08', 2, 21000.00, 63000.00, 'COMPLETED');


--  PAYMENT 

INSERT INTO Payment
(payment_id, reservation_id, employee_id, amount, payment_date, payment_method, payment_status)
VALUES
(1, 1, 1, 24000.00, '2026-01-10', 'CASH', 'PAID'),
(2, 2, 2, 45000.00, '2026-02-10', 'CARD', 'PAID'),
(3, 3, 3, 26000.00, '2026-02-20', 'CASH', 'PAID'),
(4, 4, 4, 84000.00, '2026-03-05', 'CARD', 'PAID'),
(5, 5, 5, 28000.00, '2026-03-20', 'BANK_TRANSFER', 'PAID'),
(6, 6, 6, 72000.00, '2026-04-10', 'CASH', 'PAID'),
(7, 7, 7, 66000.00, '2026-04-22', 'CARD', 'PAID'),
(8, 8, 8, 20000.00, '2026-05-07', 'CASH', 'PAID'),
(9, 9, 9, 60000.00, '2026-05-20', 'BANK_TRANSFER', 'PAID'),
(10, 10, 10, 90000.00, '2026-06-05', 'CARD', 'PAID'),
(11, 11, 11, 32000.00, '2026-06-25', 'CASH', 'PAID'),
(12, 12, 12, 25000.00, '2026-07-10', 'CARD', 'PAID'),
(13, 13, 13, 57000.00, '2026-08-08', 'BANK_TRANSFER', 'PAID'),
(14, 14, 14, 18000.00, '2026-09-10', 'CASH', 'PAID'),
(15, 15, 15, 63000.00, '2026-10-05', 'CARD', 'PAID');



--  DISPLAY ALL TABLES

SELECT * FROM Hotel;
SELECT * FROM Customer;
SELECT * FROM Room_type;
SELECT * FROM Room;
SELECT * FROM Employee;
SELECT * FROM Reservation;
SELECT * FROM Payment;