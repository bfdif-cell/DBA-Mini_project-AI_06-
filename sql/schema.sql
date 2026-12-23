CREATE DATABASE Hotel_booking_db;
USE Hotel_booking_db;

CREATE TABLE Hotel (
    hotel_id INT AUTO_INCREMENT,
    hotel_name VARCHAR(50) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL,
    star_rating INT CHECK(star_rating BETWEEN 1 AND 5),
    PRIMARY KEY(hotel_id)

);


CREATE TABLE Customer(
    customer_id INT AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL,
    PRIMARY KEY(customer_id)
);

CREATE TABLE Room_type(
    type_id INT AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    type_name VARCHAR(50) NOT NULL,
    description VARCHAR(300),
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL,
    PRIMARY KEY (type_id),
    FOREIGN KEY(hotel_id)
        REFERENCES Hotel(hotel_id),
    CHECK(price_per_night > 0),
    CHECK(capacity > 0)

);


CREATE TABLE Room(
    room_id INT AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    type_id INT NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    floor INT NOT NULL,
    room_status VARCHAR(50) NOT NULL,
    PRIMARY KEY(room_id),
    UNIQUE(hotel_id,room_number),

    FOREIGN KEY(hotel_id)
        REFERENCES Hotel(hotel_id),

    FOREIGN KEY(type_id)
        REFERENCES Room_type(type_id),

    CHECK(room_status IN ('ACTIVE', 'UNDER_MAINTENANCE', 'INACTIVE'))
);



CREATE TABLE Employee(
    employee_id INT AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    full_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    job_title VARCHAR(30) NOT NULL,
    hire_date DATE NOT NULL,
    PRIMARY KEY(employee_id),
    FOREIGN KEY(hotel_id)
       REFERENCES Hotel(hotel_id)
);

CREATE TABLE Reservation (
    reservation_id INT AUTO_INCREMENT,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    employee_id INT NOT NULL,
    booking_date DATE NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    number_of_guests INT NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    reservation_status VARCHAR(100) NOT NULL,
   
    PRIMARY KEY (reservation_id),

    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (room_id) REFERENCES Room(room_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),

    CHECK (number_of_guests > 0),
    CHECK (check_in_date < check_out_date),
    CHECK (price_per_night > 0),
    CHECK (total_amount > 0),
    CHECK (reservation_status IN ('COMPLETED', 'CONFIRMED', 'PENDING', 'CANCELLED'))
);


CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT,
    reservation_id INT NOT NULL UNIQUE,
    employee_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50) ,
    payment_status VARCHAR(50) NOT NULL,
    PRIMARY KEY(payment_id),
    FOREIGN KEY(reservation_id)
        REFERENCES Reservation(reservation_id),
    FOREIGN KEY(employee_id)
        REFERENCES Employee(employee_id),
    
    CHECK(amount>=0),
    CHECK(payment_status IN ('PAID','PARTIAL','UNPAID'))
);

SHOW TABLES ;

CREATE INDEX hotel_city_indx ON Hotel(city);
SHOW INDEX FROM Hotel;

CREATE INDEX customer_fullname_indx ON Customer(full_name);
SHOW INDEX FROM Customer;

SHOW INDEX FROM Room_type;
SHOW INDEX FROM Employee;
CREATE INDEX employee_fullname_indx ON Employee(full_name);
SHOW INDEX FROM Reservation;

CREATE INDEX payment_date_indx ON Payment(payment_date);
SHOW INDEX FROM Payment;


CREATE VIEW Reservation_details AS 
SELECT
Reservation.reservation_id,
Customer.full_name,
Room.room_number,
Reservation.check_in_date,
Reservation.check_out_date,
Reservation.reservation_status
FROM Reservation
JOIN Customer
  ON Reservation.customer_id=Customer.customer_id
JOIN Room
  ON Reservation.room_id=Room.room_id;


SELECT * FROM reservation_details;

CREATE VIEW Employee_details AS 
SELECT 
Employee.employee_id,
Employee.full_name,
Employee.job_title,
Employee.phone,
Employee.email,
Hotel.hotel_id,
Hotel.hotel_name,
Hotel.city
FROM Employee 
JOIN Hotel  ON Employee.hotel_id=Hotel.hotel_id;

SELECT * FROM Employee_details;

CREATE VIEW Payment_details AS
SELECT 
Payment.payment_id,
Payment.amount,
CONCAT(FORMAT(Payment.amount, 2), ' DA') AS amount_display,
Payment.payment_date,
Payment.payment_method,
Payment.payment_status,
Reservation.reservation_id,
Customer.customer_id,
Customer.full_name
FROM Payment 
JOIN Reservation ON Payment.reservation_id=Reservation.reservation_id
JOIN Customer ON Reservation.customer_id=Customer.customer_id;

SELECT * FROM Payment_details;

CREATE VIEW Room_details AS 
SELECT 
Room.room_id,
Room.room_number,
Room.floor,
Room.room_status,
Room_type.type_name,
Room_type.capacity,
Room_type.price_per_night,
CONCAT(FORMAT(Room_type.price_per_night, 2), ' DA') AS price_display,
Hotel.hotel_id,
Hotel.hotel_name,
Hotel.phone
FROM Room 
JOIN Room_type ON Room.type_id=Room_type.type_id
JOIN Hotel ON Room.hotel_id=Hotel.hotel_id;

SELECT * FROM Room_details;
SHOW TABLES ;



