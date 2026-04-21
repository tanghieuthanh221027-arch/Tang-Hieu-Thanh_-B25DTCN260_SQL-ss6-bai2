CREATE DATABASE HotelBooking;
USE HotelBooking;

CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT NOT NULL,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'AVAILABLE'
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Standard Room - Hotel A', 500000),
(1, 'Deluxe Room - Hotel A', 850000),
(1, 'Suite - Hotel A', 1200000),
(2, 'Single Room - Hotel B', 300000),
(2, 'Double Room - Hotel B', 550000),
(3, 'Ocean View - Hotel C', 2000000),
(3, 'Garden View - Hotel C', 1500000);

-- Code đã sửa
SELECT hotel_id , MIN(price_per_night)
FROM Rooms 
GROUP BY hotel_id;

-- Việc cố tình nhét cột room_name vào vi phạm quy tắc toán học của phép gom nhóm vì room_name mỗi dòng là 1 tên khách sạn khác nhau nên không thể gộp chung được