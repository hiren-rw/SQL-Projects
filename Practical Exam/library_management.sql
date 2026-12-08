# Final Exam : smart library management system


-- ---------------------------------------------------------------------------
-- Database Setup :
-- ---------------------------------------------------------------------------

show databases;
create database library_management;
use library_management;

-- ---------------------------------------------------------------------------
-- Creating Tables : 
-- ---------------------------------------------------------------------------

create table Authors (
    author_id int primary key auto_increment,
    name varchar(50) ,
    email varchar(50)
);

create table Members (
    member_id int primary key auto_increment,
    name varchar(50) ,
    email varchar(50),
    phone_number varchar(10),
    membership_date date 
);

create table Books (
    book_id int primary key auto_increment,
    title varchar(50) ,
    author_id int ,
    category varchar(50),
    isbn varchar(20),
    published_date date,
    price decimal(10,2),
    available_copies int,
	foreign key (author_id) references Authors(author_id)
);

create table Transactions (
    transaction_id int primary key auto_increment,
    member_id int ,
    book_id int ,
    borrow_date date ,
    return_date date,
    fine_amount decimal(10,2),
	foreign key (member_id) references Members(member_id),
	foreign key (book_id) references Books(book_id)
);


-- ---------------------------------------------------------------------------
-- 1. crud operations
-- ---------------------------------------------------------------------------

# insert new authors
insert into Authors (name, email) values
    (" Rahul Verma ", "rahul.verma@example.com"),
    ("Anita Rao", "anita.rao@example.com"),
    ("Meera Kapoor ", "meera.kapoor@example.com"),
    ("Sanjay Gupta", null),
    ("Elena Fischer", "elena.fischer@example.com"),
    ("David Clarke", "david.clarke@example.com");

# insert new members
insert into Members (name, email, phone_number, membership_date) values
    ("Aarav Shah", "aarav.shah@example.com", "9876500001", "2019-05-10"),
    ("Priya Patel", "priya.patel@example.com", "9876500002", "2021-08-15"),
    ("Rohan Mehta", "rohan.mehta@example.com", "9876500003", "2023-01-20"),
    ("Kavya Desai", null, "9876500004", "2024-06-01"),
    ("Vikram Singh", "vikram.singh@example.com", "9876500005", "2020-11-30"),
    ("Neha Joshi", "neha.joshi@example.com", "9876500006", "2022-03-12"),
    ("Isha Trivedi", "isha.trivedi@example.com", "9876500007", "2025-02-14"),
    ("Manav Rana", null, "9876500008", "2018-09-09");

# insert new books
insert into Books (title, author_id, category, isbn, published_date, price, available_copies) values
    ("Physics Made Simple", 1, "Science", "9780000000011", "2012-03-15", 350, 4),
    ("The Quantum World", 1, "Science", "9780000000028", "2018-07-20", 480, 2),
    ("Cosmic Journeys", 2, "Science", "9780000000035", "1995-05-10", 650, 0),
    ("Indian History Retold", 3, "History", "9780000000042", "1998-01-25", 300, 3),
    ("Modern India", 3, "History", "9780000000059", "2016-11-02", 520, 1),
    ("The Last Monsoon", 4, "Fiction", "9780000000066", "2005-09-14", 250, 5),
    ("Silent Streets", 4, "Fiction", "9780000000073", "2021-02-18", 399, 3),
    ("Learning Python Basics", 5, "Technology", "9780000000080", "2022-08-30", 550, 6),
    ("Data Analysis Handbook", 5, "Technology", "9780000000097", "2019-04-12", 700, 0),
    ("Garden of Words", 6, "Fiction", "9780000000103", "2000-06-06", 275, 2),
    ("The Old Lighthouse", 6, "Fiction", "9780000000110", "1990-12-01", 199, 4),
    ("Chemistry Around Us", 2, "Science", "9780000000127", "2023-03-09", 420, 3);

# insert borrow records (fine = 5 per day after 14 days)
insert into Transactions (member_id, book_id, borrow_date, return_date, fine_amount) values
    (1, 1, "2026-01-10", "2026-01-20", 0),
    (1, 2, "2026-02-05", "2026-02-25", 30),
    (1, 4, "2026-07-12", "2026-07-24", 0),
    (1, 6, "2026-09-03", "2026-09-15", 0),
    (1, 1, "2026-11-02", "2026-11-30", 70),
    (2, 2, "2026-03-10", "2026-03-22", 0),
    (5, 11, "2026-04-06", "2026-04-18", 0),
    (2, 5, "2026-06-01", "2026-06-13", 0),
    (3, 7, "2026-08-14", "2026-08-30", 10),
    (3, 8, "2026-10-05", "2026-10-18", 0),
    (3, 1, "2026-12-01", null, 0),
    (4, 8, "2026-09-20", "2026-10-12", 40),
    (4, 5, "2026-11-10", "2026-11-22", 0),
    (4, 1, "2026-08-02", "2026-08-12", 0),
    (5, 6, "2026-05-04", "2026-05-30", 60),
    (5, 4, "2026-02-15", "2026-02-27", 0),
    (6, 7, "2026-10-25", "2026-11-05", 0),
    (6, 2, "2026-11-20", "2026-12-04", 0);

select *from authors;
select *from members;
select *from books;
select *from transactions;

# update book availability after a book is borrowed
update Books set available_copies = available_copies - 1 where book_id = 12;

# update book availability after a book is returned
update Books set available_copies = available_copies + 1 where book_id = 12;

# Delete members who havent borrowed any books in the last year

delete from Members
where member_id not in (
    select member_id from Transactions 
    where borrow_date >= date_sub(curdate(), interval 1 year)
);

# retrieve all books with available copies
select * from Books where available_copies > 0;


-- ---------------------------------------------------------------------------
-- 2. sql clauses (where, having, limit)
-- ---------------------------------------------------------------------------

# books published after the year 2015
select * from Books where year(published_date) > 2015;

# top 5 most expensive books
select * from Books order by price desc limit 5;

# members who joined before 2022
select * from Members where year(membership_date) < 2022;

# Extra Query : categories having more than 2 books
select category, count(*) as total_books
from Books
group by category
having count(*) > 2;


-- ---------------------------------------------------------------------------
-- 3. sql operators (and, or, not)
-- ---------------------------------------------------------------------------

# science books priced below 500
select * from Books where category = "Science" and price < 500;

# books that are not available for borrowing
select * from Books where not available_copies > 0;

# members who joined after 2020 or have borrowed more than 3 books
select * from Members
where year(membership_date) > 2020 or member_id in (
        select member_id from Transactions
        group by member_id
        having count(*) > 3
   );


-- ---------------------------------------------------------------------------
-- 4. sorting & grouping (order by, group by)
-- ---------------------------------------------------------------------------

# all books sorted by title
select * from Books order by title;

# number of books borrowed by each member
select m.member_id, m.name, count(t.transaction_id) as books_borrowed
from Members m
left join Transactions t on m.member_id = t.member_id
group by m.member_id, m.name;

# books grouped by category with total count
select category, count(*) as total_books from Books group by category;


-- ---------------------------------------------------------------------------
-- 5. aggregate functions (sum, avg, max, min, count)
-- ---------------------------------------------------------------------------

# total number of books in each category
select category, count(*) as total_books
from Books
group by category;

# average price of books in the library (with min and max)
select avg(price) as average_price,
       min(price) as lowest_price,
       max(price) as highest_price
from Books;

# most borrowed book
select b.book_id, b.title, count(t.transaction_id) as times_borrowed
from Books b
inner join Transactions t on b.book_id = t.book_id
group by b.book_id, b.title
order by times_borrowed desc
limit 1;

# total fines collected
select sum(fine_amount) as total_fines from Transactions;


-- ---------------------------------------------------------------------------
-- 6. primary & foreign key relationships
-- ---------------------------------------------------------------------------

# Already Established all connections when creating tables!


-- ---------------------------------------------------------------------------
-- 7. joins
-- ---------------------------------------------------------------------------

# books with their author names (inner join)
select b.book_id, b.title, a.name as author_name
from Books b inner join Authors a 
on b.author_id = a.author_id;

# members who have borrowed books (left join)
select m.member_id, m.name, b.title, t.borrow_date, t.return_date
from Members m
left join Transactions t on m.member_id = t.member_id
left join Books b on t.book_id = b.book_id
where t.transaction_id is not null;

# books that have not been borrowed (right join)
select b.book_id, b.title
from Transactions t
right join Books b on t.book_id = b.book_id
where t.transaction_id is null;

# members who have never borrowed a book (full outer join)
select m.member_id, m.name
from Members m
left join Transactions t on m.member_id = t.member_id
where t.transaction_id is null
union
select m.member_id, m.name
from Members m
right join Transactions t on m.member_id = t.member_id
where m.member_id is null;


-- ---------------------------------------------------------------------------
-- 8. subqueries
-- ---------------------------------------------------------------------------

# books borrowed by members who registered after 2022
select title
from Books
where book_id in (
    select book_id from Transactions where member_id in (
        select member_id from Members where year(membership_date) > 2022
    )
);

# most borrowed book
select title as most_borrowed_book
from Books
where book_id = (
    select book_id from Transactions group by book_id 
    order by count(*) desc limit 1
);

# members who have never borrowed a book
select *from Members where member_id not in (select member_id from Transactions);


-- ---------------------------------------------------------------------------
-- 9. date & time functions
-- ---------------------------------------------------------------------------

# count of books by publication year
select year(published_date) as publication_year, count(*) as total_books
from Books
group by year(published_date)
order by publication_year;

# days between borrow_date and return_date, and late return fine
# (14 days allowed, fine of 5 per extra day)
select transaction_id,
       borrow_date,
       return_date,
       datediff(return_date, borrow_date) as days_borrowed,
       greatest(datediff(return_date, borrow_date) - 14, 0) * 5 as late_fine
from Transactions
where return_date is not null;

# borrow_date formatted as dd-mm-yyyy
select transaction_id, date_format(borrow_date, "%d-%m-%Y") as borrow_date
from Transactions;


-- ---------------------------------------------------------------------------
-- 10. string manipulation functions
-- ---------------------------------------------------------------------------

# book titles in uppercase
select book_id, upper(title) as title from Books;

# author names with whitespace trimmed
select author_id, trim(name) as name from Authors;

# missing email values replaced with "Not Provided"
select member_id, name, ifnull(email, "Not Provided") as email from Members;
select author_id, trim(name) as name, ifnull(email, "Not Provided") as email from Authors;


-- ---------------------------------------------------------------------------
-- 11. window functions
-- ---------------------------------------------------------------------------

# rank books by number of times borrowed
select b.book_id,
       b.title,
       count(t.transaction_id) as times_borrowed,
       rank() over (order by count(t.transaction_id) desc) as borrow_rank
from Books b
left join Transactions t on b.book_id = t.book_id
group by b.book_id, b.title;

# cumulative number of books borrowed per member
select member_id,
       transaction_id,
       borrow_date,
       count(*) over (
           partition by member_id
           order by borrow_date, transaction_id
       ) as cumulative_books
from Transactions;

# moving average of books borrowed over the last 3 months
with monthly_borrows as (
    select date_format(borrow_date, "%Y-%m") as borrow_month,
           count(*) as books_borrowed
    from Transactions
    group by date_format(borrow_date, "%Y-%m")
)
select borrow_month,
       books_borrowed,
       avg(books_borrowed) over (
           order by borrow_month
           rows between 2 preceding and current row
       ) as moving_avg_3_months
from monthly_borrows;


-- ---------------------------------------------------------------------------
-- 12. case expressions
-- ---------------------------------------------------------------------------

# membership_status: active if borrowed in the last 6 months, else inactive
select m.member_id,
       m.name,
       case
           when max(t.borrow_date) >= date_sub(curdate(), interval 6 month) then "Active"
           else "Inactive"
       end as membership_status
from Members m
left join Transactions t on m.member_id = t.member_id
group by m.member_id, m.name;

# categorize books by publication year
select book_id,
       title,
       published_date,
       case
           when year(published_date) > 2020 then "New Arrival"
           when year(published_date) < 2000 then "Classic"
           else "Regular"
       end as book_type
from Books;

# END!