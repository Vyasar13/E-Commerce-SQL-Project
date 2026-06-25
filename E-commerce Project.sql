create database E_commerce;
use E_commerce; 

create table Customers(
customer_id int primary key,
customer_name varchar(100),
email varchar(100),
city varchar(100),
join_date int);

describe Customers;

create table Products(
product_id int,
product_name varchar(100),
category varchar(100),
price int,
stock int);

describe Products;

create table Orders(
order_id int,
customer_id int,
order_date int,
total_amount int );
 
describe Orders;

create table Order_Details(
order_detail_id int,
order_id int,
product_id int,
quantity int);

describe Order_Details;

create table Payments(
payment_id int,
order_id int,
payment_method varchar(100),
payment_status varchar(100));

describe Payments;

INSERT INTO Customers
(customer_id, customer_name, email, city, join_date)
VALUES
(1,'Arun Kumar','arun@gmail.com','Chennai','2025-01-10'),
(2,'Priya S','priya@gmail.com','Madurai','2025-01-15'),
(3,'Ravi M','ravi@gmail.com','Coimbatore','2025-02-05'),
(4,'Karthik R','karthik@gmail.com','Salem','2025-02-20'),
(5,'Divya P','divya@gmail.com','Trichy','2025-03-01'),
(6,'Naveen K','naveen@gmail.com','Chennai','2025-03-10'),
(7,'Sneha V','sneha@gmail.com','Madurai','2025-03-15'),
(8,'Ajay T','ajay@gmail.com','Bangalore','2025-04-01');

select * from Customers;

INSERT INTO Products
(product_id, product_name, category, price, stock)
VALUES
(101,'Laptop','Electronics',55000,20),
(102,'Mobile Phone','Electronics',25000,50),
(103,'Headphones','Accessories',3000,100),
(104,'Smart Watch','Accessories',7000,60),
(105,'Keyboard','Accessories',1500,80),
(106,'Shoes','Fashion',4000,70),
(107,'T-Shirt','Fashion',1000,150),
(108,'Tablet','Electronics',30000,30);

select * from Products;

INSERT INTO Orders
(order_id, customer_id, order_date, total_amount)
VALUES
(1001,1,'2025-04-05',58000),
(1002,2,'2025-04-08',25000),
(1003,3,'2025-04-10',30000),
(1004,1,'2025-05-01',7000),
(1005,4,'2025-05-03',60000),
(1006,5,'2025-05-10',8000),
(1007,6,'2025-05-15',55000),
(1008,7,'2025-06-01',12000),
(1009,8,'2025-06-05',30000),
(1010,3,'2025-06-10',4000);

select * from Orders;

INSERT INTO order_details
(order_detail_id, order_id, product_id, quantity)
VALUES
(1,1001,101,1),
(2,1001,103,1),
(3,1002,102,1),
(4,1003,108,1),
(5,1004,104,1),
(6,1005,101,1),
(7,1005,105,3),
(8,1006,106,2),
(9,1007,101,1),
(10,1008,107,5),
(11,1009,108,1),
(12,1010,103,1);

select * from order_details;

INSERT INTO Payments
(payment_id, order_id, payment_method, payment_status)
VALUES
(501,1001,'UPI','Completed'),
(502,1002,'Card','Completed'),
(503,1003,'UPI','Completed'),
(504,1004,'Cash','Completed'),
(505,1005,'Card','Completed'),
(506,1006,'UPI','Pending'),
(507,1007,'Card','Completed'),
(508,1008,'UPI','Completed'),
(509,1009,'Cash','Completed'),
(510,1010,'UPI','Completed');

select * from Payments;

-----------------------------------TOTAL REVENUE--------------------------

select SUM(total_amount) as TOTAL_REVENUE from Orders;

----------------------------------HIGHEST ORDER AMOUNT-------------------

select * from orders order by total_amount desc limit 1;

--------------------------------TOP SELLING PRODUCT-----------------

SELECT product_id SUM(quantity) AS total_sold FROM order_details GROUP BY product_id ORDER BY total_sold DESC;

-------------------------------PRODUCT NAMES WITH SALES--------------------

SELECT p.product_name,SUM(od.quantity) AS quantity_sold
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY quantity_sold DESC;

--------------------------------CUSTOMER TOTAL SPENDING-------------------------------

SELECT c.customer_name,SUM(o.total_amount) AS spending
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_name
ORDER BY spending DESC;

---------------------------------MONTHLY SALES REPORT-----------------------------------

SELECT MONTH(order_date) AS Month,SUM(total_amount) AS Sales FROM orders GROUP BY MONTH(order_date);

---------------------------------PAYMENT METHOD ANALYSIS----------------------------------

select payment_method,count(*) as total from Payments group by payment_method;

---------------------------------LOW STOCK PRODUCT-----------------------

select * from products where stock < 50;

-----------------------------------CATEGORY WISE REVENUE-----------------

SELECT p.category,SUM(p.price * od.quantity) AS revenue
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY revenue DESC;

----------------------------------REPEATED CUSTOMERS--------------------

SELECT customer_id,COUNT(order_id) AS total_orders FROM orders GROUP BY customer_id HAVING COUNT(order_id) > 1;

---------------------------------PENDING PAYMENTS--------------------

select * from payments where payment_status = 'Pending';

--------------------------------PRODUCT STOCK ALERT---------------

SELECT product_name, stock FROM products WHERE stock < 40;

-----------------------------------------------------------------------------------------------------------
