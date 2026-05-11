CREATE DATABASE movie_db;
USE movie_db;

-- Phần 1 

-- Bảng Movies
CREATE TABLE movies (
	movie_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(100) UNIQUE,
    duration INT,
    category VARCHAR(50)
);

-- Bảng Showtimes
CREATE TABLE showtimes (
	show_id VARCHAR(5) PRIMARY KEY ,
    movie_id VARCHAR(5),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    room_name VARCHAR(50), 
    start_time DATETIME,
    ticket_price DECIMAL(10,2)
);

-- Bảng Customers
CREATE TABLE customers (
	customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(100) UNIQUE
);

-- Bảng Tickets
CREATE TABLE tickets (
	ticket_id INT PRIMARY KEY,
    show_id VARCHAR(5),
    FOREIGN KEY (show_id) REFERENCES showtimes(show_id),
    customer_id VARCHAR(5),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    seat_number VARCHAR(10) UNIQUE,
    status VARCHAR(20)
);

-- Chèn dữ liệu
INSERT INTO movies
VALUES
('M01', 'Avatar2', '190', 'Hành động'),
('M02', 'Joker', '120', 'Tâm lý'),
('M03', 'Toy Story 4', '100', 'Hoạt hình'),
('M04', 'Interstellar', '169', 'Khoa học');

INSERT INTO showtimes
VALUES
('S01','M01', 'Cinema 01', '2025-10-01 19:00:00', '120000.00'),
('S02','M02', 'Cinema 02', '2025-10-01 20:00:00', '90000.00'),
('S03','M03', 'Cinema 03', '2025-10-02 09:00:00', '80000.00'),
('S04','M04', 'Cinema 04', '2025-10-02 14:00:00', '150000.00');

INSERT INTO customers
VALUES
('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'),
('C02', 'Trần Thị Mai', 'mai.nt@gmail.com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333');

INSERT INTO tickets
VALUES
('1','S01', 'C01', 'A01', 'Booked'),
('2','S02', 'C02', 'B05', 'Booked'),
('3','S03', 'C03', 'A02', 'cancelled'),
('4','S04', 'C01', 'C10', 'Booked'),
('5','S03', 'C02', 'D01', 'Booked');

-- YC3:
SET SQL_SAFE_UPDATES = 0;
UPDATE showtimes
SET ticket_price = ticket_price * 1.1;
SET SQL_SAFE_UPDATES = 1;

-- YC4:
SET SQL_SAFE_UPDATES = 0;
UPDATE customers
SET phone = '0988888888'
WHERE full_name = 'Nguyễn Văn An';
SET SQL_SAFE_UPDATES = 1;

-- YC5:
SET SQL_SAFE_UPDATES = 0;
DELETE FROM tickets
WHERE status = 'cancelled';
SET SQL_SAFE_UPDATES = 1;

-- Phần 2

-- YC6:
SELECT * FROM movies
WHERE duration > 120;

-- YC7:
SELECT full_name, email 
FROM customers
WHERE full_name LIKE '%Mai%' ;

-- YC8:
SELECT show_id, room_name, start_time 
FROM showtimes
ORDER BY start_time DESC;

-- YC9:
SELECT *
FROM showtimes, tickets
WHERE tickets.show_id = showtimes.show_id
ORDER BY ticket_price DESC LIMIT 3;

-- YC10:
SELECT title, duration
FROM movies 
LIMIT 1, 2;


