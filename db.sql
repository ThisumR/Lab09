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
