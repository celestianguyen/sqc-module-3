-- a. Create database
CREATE DATABASE store_management;
USE store_management;

-- b. Create table
CREATE TABLE product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    price DOUBLE NULL,
    stock INT NULL
);

-- c.Insert data
INSERT INTO product
VALUES (2, 'Laptop', 'Gaming laptop', 15000000, 10);

INSERT INTO product (name, description, price, stock)
VALUES ('Keyboard', 'Mechanical keyboard', 800000, 20);

INSERT INTO product (name)
VALUES ('Mouse');

-- d.Query data
SELECT * FROM product;

SELECT id, name, price
FROM product;

SELECT id, name, price
FROM product
WHERE price < 10000000;

-- e. Update data
SET sql_safe_updates = 0;

UPDATE product
SET stock = 100;

SET sql_safe_updates = 1;

UPDATE product
SET price = 12000000
WHERE id = 1;
-- f. Modify table
ALTER TABLE product
ADD COLUMN barcode VARCHAR(100) NULL;

ALTER TABLE product
ADD COLUMN warranty VARCHAR(50) DEFAULT '6 months';

-- g. Delete data
SET sql_safe_updates = 0;

DELETE FROM product;

SET sql_safe_updates = 1;

INSERT INTO product (name, description, price, stock)
VALUES ('Headphones', 'Wireless headphones', 1200000, 15);

DELETE FROM product
WHERE id = 5;
-- h.Drop table
DROP TABLE product;

-- i.Drop database
DROP DATABASE store_management;
DROP DATABASE IF EXISTS store_management;