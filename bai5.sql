DROP DATABASE bai5_db;

CREATE DATABASE bai5_db;

USE bai5_db;

CREATE TABLE Rooms(
	room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings(
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT
);

INSERT INTO Rooms (room_name) 
VALUES
('Deluxe Room'),
('Standard Room'),
('Suite Room'),
('Single Room'),
('Double Room');

-- Bookings (có cả NULL để tạo bug)
INSERT INTO Bookings (room_id) 
VALUES
(1),
(2),
(NULL);  

SELECT r.room_id, r.room_name FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;