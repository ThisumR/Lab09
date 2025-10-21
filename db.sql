-- Create database (run in phpMyAdmin if needed)
-- CREATE DATABASE exhibition_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- Use the DB (skip on phpMyAdmin if already selected)
-- USE exhibition_db;

-- Create table
CREATE TABLE IF NOT EXISTS cars (
  car_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  make   VARCHAR(25) NOT NULL,
  model  VARCHAR(40) NOT NULL,
  price  FLOAT NOT NULL,
  yom    INT NOT NULL
);

-- Optional sample data
-- INSERT INTO cars (make, model, price, yom) VALUES
-- ('Toyota', 'Corolla', 15250, 2018),
-- ('Honda', 'Civic', 18990, 2019),
-- ('Mazda', '3', 17650, 2017);









INSERT INTO cars (make, model, price, yom) VALUES
('Holden', 'Astra',     14000, 2009),
('BMW',    'X3',        35000, 2010),
('Ford',   'Falcon',    39000, 2013),
('Toyota', 'Corolla',   20000, 2012),
('Holden', 'Commodore', 28000, 2009);



-- 1) everything
SELECT * FROM cars;

-- 2) sort by make, then model
SELECT make, model, price FROM cars ORDER BY make, model;

-- 3) price >= 20000
SELECT make, model FROM cars WHERE price >= 20000;

-- 4) average price by make
SELECT make, AVG(price) AS avg_price FROM cars GROUP BY make;

-- 5) price strictly between 10,000 and 15,000
SELECT make, model FROM cars WHERE price < 15000 AND price > 10000;
