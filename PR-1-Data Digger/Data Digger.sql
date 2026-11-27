show databases;
create database DataDigger;
use DataDigger;

-- Table-1 : Cutomers

create table Customers(
	CustomerID int,
    Name varchar(30),
    Email varchar(30),
    Address varchar(100)
);

desc Customers;
select *from customers;

-- Queries :
# 1. Insert at least 5 sample customers into the Customers table
insert into Customers Values
(1, "Alice", "alice@gmail.com", "10 MG Road, Mumbai"),
(2, "Bob", "bob@gmail.com", "22 Park Street, Kolkata"),
(3, "Charlie", "charlie@gmail.com", "45 CG Road, Ahmedabad"),
(4, "David", "david@gmail.com", "78 Brigade Road, Banglore"),
(5, "Alice", "alice2@gmail.com", "90 Ring Road, Surat");

# 2. Retrieve all customer details
select * from Customers;

# 3. Update a customer's address
update Customers set Address = "55 Station Road, Pune" where CustomerId = 2;

# 4. Delete a customer using their CustomerID
delete from Customers where CustomerID = 4;

# 5. Display all customers whose name is "Alice"
select *from Customers where Name = "Alice";


-- Table-2 : Orders
create table Orders(
	OrderID int,
    CustomerID int,
    OrderDate date,
    TotalAmount decimal(10, 2)
);

desc Orders;
select *from Orders;

-- Queries :
# 1. Insert sample orders
insert into Orders values
(101, 1, "2026-11-20", 1500),
(102, 2, "2026-11-15", 2500),
(103, 1, "2026-11-10", 800),
(104, 3, "2026-09-05", 3200),
(105, 5, "2026-11-22", 1200);

# 2. Retrive all orders made by a specific customer
select *from Orders where CustomerID = 1;

# 3. Update an order's total amount
update Orders set TotalAmount = 1800 where OrderID = 101;

# 4. Delete an order using its OrderID
delete from orders where OrderID = 104;

# 5. Retrieve orders placed in the last 30 days
select *from Orders where OrderDate >= "2026-10-26";

# 6. Retrieve the highest, lowest, and average order amount
select 
max(TotalAmount) as Highest_Amount,
min(TotalAmount) as Lowest_Amount,
avg(TotalAmount) as Average_Amount
from Orders;

-- Table-3 : Products
create table Products(
	ProductID int,
    ProductName varchar(30),
    Price decimal(10, 2),
    Stock int
);

desc Products;
select *from Products;

-- Queries :
# 1. Insert at least 5 sample products
insert into Products values
(201, "Wireless Mouse", 600, 20),
(202, "Keyboard", 1200, 15),
(203, "Headphones", 1800, 10),
(204, "USB Cable", 300, 0),
(205, "Smart Watch", 3500, 8);

# 2. Retrieve all products sorted by price in descending order
select *from Products order by Price desc;

# 3. Update the price of a specific product
update Products set Price = 1400 where ProductID = 202;

# 4. Delete a product if it's out of stock
delete from Products where stock = 0;

# 5. Retrieve products whose price is between ₹500 and ₹2000
select *from Products where price >= 500 and price <= 2000;

# 6. Retrieve the most expensive and cheapest product
select 
max(price) as Most_Expensive,
min(price) as Cheapest
from products;


-- Table-4 : OrderDetails
create table OrderDetails(
	OrderDetailID int,
    OrderID int,
    ProductID int,
    Quantity int,
    SubTotal decimal(10,2)
);

desc OrderDetails;
select *from OrderDetails;

-- Queries : 
# 1. Insert at least 5 sample records
insert into OrderDetails values
(1, 101, 201, 2, 1200),
(2, 101, 202, 1, 1400),
(3, 102, 203, 1, 1800),
(4, 103, 201, 3, 1800),
(5, 105, 205, 1, 3500);

# 2. Retrieve all order details for a specific order
select *from OrderDetails where orderid = 101;

# 3. Calculate the total revenue generated from all orders
select sum(subtotal) as Total_Revenue from OrderDetails;

# 4. Retrieve the top 3 most ordered products
select productid, sum(quantity) as Total_Quantity
from orderdetails
group by productid
order by Total_Quantity desc
limit 3;

# 5. Count how many times a specific product has been sold
select count(*) as total_sell from orderdetails where productid = 201;