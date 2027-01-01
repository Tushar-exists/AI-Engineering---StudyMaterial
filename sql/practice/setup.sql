-- Practice data for sql/practice/README.md (MySQL 8).
-- Small on purpose, with ties, NULLs and a customer with no orders.
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

CREATE TABLE customers (id INT PRIMARY KEY, name VARCHAR(50), city VARCHAR(50));
CREATE TABLE orders (id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2));
CREATE TABLE employees (id INT PRIMARY KEY, name VARCHAR(50), dept VARCHAR(50), salary INT, manager_id INT);

INSERT INTO customers VALUES
(1,'Asha','Delhi'),(2,'Ravi','Mumbai'),(3,'Meera','Delhi'),(4,'Kabir',NULL);

INSERT INTO orders VALUES
(1,1,'2026-10-01',500.00),(2,1,'2026-10-02',700.00),(3,1,'2026-10-03',200.00),
(4,2,'2026-10-01',900.00),(5,2,'2026-11-15',900.00),
(6,3,'2026-11-20',NULL),(7,3,'2026-12-05',300.00);

INSERT INTO employees VALUES
(1,'Nisha','Data',200,NULL),(2,'Arjun','Data',150,1),(3,'Dev','Data',150,1),
(4,'Sara','Sales',180,1),(5,'Imran','Sales',190,4),(6,'Tara','Sales',120,4);
