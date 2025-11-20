create database qtkd2;
use qtkd2;
create table flight(
	flight_id varchar(10) primary key,
    airline_name varchar(100),
    departure_airport varchar(100),
    arrival_airport varchar(100),
    departure_time datetime,
    arrival_time datetime,
    ticket_price decimal
);
create table pasenger(
	passenger_id varchar(10) primary key,
    passenger_full_name varchar(150) not null,
    passenger_email varchar(225) unique,
    passenger_phone varchar(15) unique,
	passenger_bod date,
    passenger_gender enum ( 'Nam', 'Nữ', 'Khác')
);
create table booking(
	booking_id int primary key auto_increment,
    passenger_id varchar(16) not null,
    flight_id varchar(16) not null,
    foreign key (passenger_id) references pasenger(passenger_id),
	foreign key (flight_id) references flight(flight_id),
    booking_date date,
    booking_status enum('Comfirmed', 'Cancelled', 'Pending')
);
create table payment(
	payment_id int primary key auto_increment,
    booking_id int not null,
    foreign key(booking_id) references booking(booking_id),
    payment_method enum('Credit Card', 'Bank Transfer', 'Cash'),
    payment_amount decimal(10,2),
    payment_date date,
    payment_status enum('Success', 'Failed', 'Pending')
);
insert into flight (flight_id, airline_name, departure_airport, arrival_airport, departure_time, arrival_time, ticket_price) 
VALUES
('F001', 'VietJet Air', 'Tan Son Nhat', 'Nha Trang', '2025-03-01 08:00:00', '2025-03-01 10:00:00', 150.5),
('F002', 'Vietnam Airlines', 'Noi Bai', 'Hanoi', '2025-03-01 09:00:00', '2025-03-01 11:30:00', 200.0),
('F003', 'Bamboo Airways', 'Da Nang', 'Phu Quoc', '2025-03-01 10:00:00', '2025-03-01 12:00:00', 120),
('F004', 'Vietravel Airlines', 'Can Tho', 'Ho Chi Minh', '2025-03-01 11:00:00', '2025-03-01 12:30:00', 180.0);
insert into pasenger (passenger_id, passenger_full_name, passenger_email, passenger_phone, passenger_bod, passenger_gender) 
VALUES
('P0001', 'Nguyen Anh Tuan', 'tuan.nguyen@example.com', '0901234567', '1995-05-15', 'Nam'),
('P0002', 'Tran Thi Mai', 'mai.tran@example.com', '0912345678', '1996-06-16', 'Nữ'),
('P0003', 'Le Minh Tuan', 'tuan.le@example.com', '0923456789', '1997-07-17', 'Nam'),
('P0004', 'Pham Hong Son', 'son.pham@example.com', '0934567890', '1998-08-18', 'Nam'),
('P0005', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0945678901', '1999-09-19', 'Nữ'),
('P0006', 'Vu Thi Bao', 'bao.vu@example.com', '0956789012', '2000-10-20', 'Nữ'),
('P0007', 'Doan Minh Hoang', 'hoang.doan@example.com', '0967890123', '2001-11-21', 'Nam'),
('P0008', 'Nguyen Thi Thanh', 'thanh.nguyen@example.com', '0978901234', '2002-12-22', 'Nữ'),
('P0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0989012345', '2003-01-23', 'Nữ'),
('P0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0990123456', '2004-02-24', 'Nam');
insert into booking (booking_id, passenger_id, flight_id, booking_date, booking_status) 
VALUES
(1, 'P0001', 'F001', '2025-02-20', 'Comfirmed'),
(2, 'P0002', 'F002', '2025-02-21', 'Cancelled'),
(3, 'P0003', 'F003', '2025-02-22', 'Pending'),
(4, 'P0004', 'F004', '2025-02-23', 'Comfirmed'),
(5, 'P0005', 'F001', '2025-02-24', 'Pending'),
(6, 'P0006', 'F002', '2025-02-25', 'Comfirmed'),
(7, 'P0007', 'F003', '2025-02-26', 'Cancelled'),
(8, 'P0008', 'F004', '2025-02-27', 'Pending'),
(9, 'P0009', 'F001', '2025-02-28', 'Comfirmed'),
(10, 'P0010', 'F002', '2025-02-28', 'Pending'),
(11, 'P0001', 'F003', '2025-03-01', 'Comfirmed'),
(12, 'P0002', 'F004', '2025-03-02', 'Cancelled'),
(13, 'P0003', 'F001', '2025-03-03', 'Pending'),
(14, 'P0004', 'F002', '2025-03-04', 'Comfirmed'),
(15, 'P0005', 'F003', '2025-03-05', 'Cancelled'),
(16, 'P0006', 'F004', '2025-03-06', 'Pending'),
(17, 'P0007', 'F001', '2025-03-07', 'Comfirmed'),
(18, 'P0008', 'F002', '2025-03-08', 'Cancelled'),
(19, 'P0009', 'F003', '2025-03-09', 'Pending'),
(20, 'P0010', 'F004', '2025-03-10', 'Comfirmed');
insert into Payment (payment_id, booking_id, payment_method, payment_amount, payment_date, payment_status) 
VALUES
(1, 1, 'Credit Card', 150.50, '2025-02-20', 'Success'),
(2, 2, 'Bank Transfer', 200.00, '2025-02-21', 'Failed'),
(3, 3, 'Cash', 120.80, '2025-02-22', 'Pending'),
(4, 4, 'Credit Card', 180.00, '2025-02-23', 'Success'),
(5, 5, 'Bank Transfer', 150.50, '2025-02-24', 'Pending'),
(6, 6, 'Cash', 200.00, '2025-02-25', 'Success'),
(7, 7, 'Credit Card', 120.80, '2025-02-26', 'Failed'),
(8, 8, 'Bank Transfer', 180.00, '2025-02-27', 'Pending'),
(9, 9, 'Cash', 150.50, '2025-02-28', 'Success'),
(10, 10, 'Credit Card', 200.00, '2025-03-01', 'Pending');
set sql_safe_updates = 0;
UPDATE Payment 
SET payment_status = 'Success' 
WHERE payment_amount > 0 
AND payment_method = 'Credit Card'
AND payment_date < CURRENT_DATE;
UPDATE Payment 
SET payment_status = 'Failed' 
WHERE payment_method = 'Bank Transfer' 
AND payment_amount < 100
AND payment_date < CURRENT_DATE;
DELETE FROM Payment 
WHERE payment_status = 'Failed' 
AND payment_method = 'Cash';


SELECT passenger_id, passenger_full_name, passenger_email, passenger_bod, passenger_gender
FROM pasenger
ORDER BY passenger_full_name ASC
LIMIT 5;

SELECT flight_id, airline_name, departure_airport, arrival_airport
FROM flight
ORDER BY ticket_price DESC;

SELECT p.passenger_id, p.passenger_full_name, f.flight_id, f.airline_name, b.booking_status
FROM pasenger p
JOIN booking b ON p.passenger_id = b.passenger_id
JOIN flight f ON b.flight_id = f.flight_id
WHERE  b.booking_status = 'Comfirmed';

SELECT b.booking_id, p.passenger_id, f.flight_id
FROM booking b
JOIN pasenger p ON b.passenger_id = p.passenger_id
JOIN flight f ON b.flight_id = f.flight_id
WHERE b.booking_status = 'Pending'




















