-- PR-2 : Data Transformer.

show databases;
create database pr2_data_transformer;
use pr2_data_transformer;

-- 1. Customers table
create table Customers(
	CustomerID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Email varchar(50),
    RegistrationDate date
);

insert into customers values
(1, "John", "Doe", "john.doe@email.com", "2022-03-15"),
(2, "Jane", "Smith", "jane.smith@email.com", "2021-11-02");

select *from customers;

-- 2. Orders table
create table Orders(
	OrderID int primary key,
    CustomerID int,
    OrderDate date,
    TotalAmount decimal(10, 2),
    foreign key (customerid) references customers(customerid)
    
);

insert into orders values
(101, 1, "2023-07-01", 150.50),
(102, 2, "2023-07-03", 200.75);

select *from orders;


-- 3. Employees table
create table Employees(
	EmployeeID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Department varchar(50),
    HireDate date,
    Salary decimal(10, 2)
);

insert into employees values
(1, "Mark", "Johnson", "Sales", "2020-01-15", 50000.00),
(2, "Susan", "Lee", "HR", "2021-03-20", 55000.00);

select *from employees;

-- Queries : 
# 1. INNER JOIN: Retrieve all orders and customer details where orders exist.
select o.*, c.customerid, c.firstname, c.lastname, c.email
from orders o inner join customers c
on o.customerid = c.customerid;


# 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any).
select c.*, o.orderid, o.orderdate, o.totalamount
from customers c left join orders o
on c.customerid = o.customerid;


# 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any).
select o.*, c.firstname, c.lastname, c.email, c.registrationdate
from customers c right join orders o
on c.customerid = o.customerid;


# 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching.
select c.customerid, c.firstname, c.lastname, o.orderid, o.orderdate, o.totalamount
from customers c left join orders o
on c.customerid = o.customerid
union
select c.customerid, c.firstname, c.lastname, o.orderid, o.orderdate, o.totalamount
from customers c right join orders o
on c.customerid = o.customerid;


# 5. subquery to find customers who have placed orders worth more than the average amount.
select *from customers
where customerid in(
	select customerid from orders
    where totalamount > (
		select avg(totalamount) from orders
    )
);


# 6. subquery to find employees with salaries above the average salary.
select *from employees 
where salary > (select avg(salary) from employees);


# 7. extract the year and month from the orderdate.
select orderid, orderdate,
	year(orderdate) as OrderYear,
    month(orderdate) as OrderMonth
from orders;


# 8. calculate the difference in days between two dates (order date and current date).
select orderid, orderdate, 
	datediff(curdate(),orderdate) as Diff_in_days
from orders;


# 9. format the orderdate to a more readable format (e.g., "dd-mmm-yyyy").
select orderid,
	date_format(orderdate, "%d-%b-%Y") as formatted_date
from orders;


# 10. concatenate firstname and lastname to form a full name.
select customerid,
	concat(firstname," ", lastname) as fullname
from customers;


# 11. replace part of a string (e.g., replace "john" with "jonathan").
select customerid,
	replace(firstname, "John", "Jonathan") as updated
from customers;


# 12. convert firstname to uppercase and lastname to lowercase.
select upper(firstname), lower(lastname) from customers;


# 13. trim extra spaces from the email field.
select customerid, trim(email) as trimmed from customers;


# 14. calculate the running total of totalamount for each order.
select orderid, orderdate, totalamount,
	sum(totalamount) over(order by orderdate, orderid) as runningtotal
from orders;


# 15. rank orders based on totalamount using the rank() function.
select orderid, totalamount,
	rank() over(order by totalamount desc) as orderrank
from orders;


# 16. assign a discount based on totalamount in orders (e.g., > 1000: 10% off, > 500: 5% off).
select 
    orderid, totalamount,
    case 
        when totalamount > 1000 then "10% off"
        when totalamount > 500 then "5% off"
        else "no discount"
    end as discount
from orders o;


# 17. categorize employees" salaries as high, medium, or low.
select 
    employeeid, firstname, lastname, salary,
    case 
        when salary >= 55000 then "high"
        when salary >= 50000 then "medium"
        else "low"
    end as salarycategory
from employees;