CREATE DATABASE hotel_reservation;
USE hotel_reservation;

CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE,
    room_type VARCHAR(50),
    price DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'Available'
);

CREATE TABLE booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    total_amount DECIMAL(10,2),
    booking_status VARCHAR(20) DEFAULT 'Confirmed',
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_mode VARCHAR(20),
    payment_status VARCHAR(20),
    FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
);

CREATE TABLE user_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    action_done VARCHAR(255),
    log_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
);


INSERT INTO room (room_number, room_type, price) VALUES
('101','Single',1500.00),
('102','Double',2500.00),
('201','Deluxe',4000.00),
('202','Suite',7000.00);

INSERT INTO customer (name, email, phone) VALUES
('Akhil Kumar','akhil@example.com','9876543210'),
('Priya Sharma','priya@example.com','9123456780');

