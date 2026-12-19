-- show database list 
show databases;
-- create database 
create database cwpc;
-- delete database
-- drop database cwpc;
-- Select database
use cwpc;
-- create table  
create table students(
	student_id int,
    name varchar(50),
    mobile varchar(20),
    city varchar(50),
    dob date,
    marks int,
    subject enum("java","c","python","sql")
);
-- show table list form seleted database 
show tables;
-- show table records 
select * from students;
-- add record into table 
insert into students 
values(101,"prachi","987654321","Mumbai","2008-10-23",98,"java");



-- introduction of Database 
-- intro - Sql
-- Create Database 
-- drop Database
-- select Database

-- Date 05 - 11 - 1990
-- create table 

create table employee(
	emp_id int primary key,
    name varchar(100),
    dept enum("HR","Sales","IT"),
    email varchar(100) unique key,
    mobile varchar(100) unique,
    age int
);

-- show table 
select * from employee;

-- method 1
insert into employee value(101,"prachi","IT","prachi@cwpc.in","1236549877",23);

-- method 2
insert into employee (emp_id,name,dept,email,mobile) 
value(102,"Nishant","Sales","nishant@cwpc.in","1236549856");

-- final way to create a table 

create table employee1(
	emp_id int primary key auto_increment,
    name varchar(100),
    dept enum("HR","Sales","IT"),
    email varchar(100) unique key,
    mobile varchar(100) unique,
    age int
);

insert into employee1 (name,dept,email,mobile,age) 
value("Nishant","Sales","nishant@cwpc.in","1236549856",24);

select * from employee1;

insert into employee1 (emp_id,name,dept,email,mobile,age) 
value(101,"aryan","IT","aryan@cwpc.in","1236547851",45);

insert into employee1 (name,dept,email,mobile,age) 
value("aryan1","IT","aryan1@cwpc.in","11236547851",45);

-- insert query 

-- Date 12 - 11 - 2026

-- where 
use classicmodels;
-- show list of tables 
show tables;
-- select customers tables 
select * from customers;

-- where
select * from customers where country = "Italy";
select * from customers where country = "USA";
select * from customers where creditlimit = 0.0;

-- and operator

select * from customers where creditlimit = 0.0 and Country = "USA";
-- or operator
select * from customers where creditlimit = 0.0 or Country = "USA";
  
-- Date 17 Nov 2026
-- update query 
use classicmodels;
select * from customers;
-- select customers 103 
select * from customers where customernumber = 103;
-- now use update creditlimit
update customers set creditlimit = 100000 where customernumber = 103;
-- delete data from table 
select * from customers where customernumber = 112;
delete from customers where customernumber = 112;
-- like 
select * from customers where customername like "%ge";
select * from customers where customername like "aus%";
select * from customers where customername like "%Gift%";
-- top (limit)
select * from customers limit 5;

-- order by
use classicmodels;
select * from customers order by creditlimit asc;
select * from customers order by creditlimit desc;
-- group by
select country from customers group by country;
-- count total country
select count(country) from customers;
-- count country group 
select country , count(country) as total_count from customers group by country;
-- distinct keyword
select distinct country from customers;
-- Constraints (keys) -Date 05 - 12 - 2026

create database cwpc99;
use cwpc99;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

select * from customers;
select * from orders;
insert into customers values(1,'prachi','mumbai');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES(101, 1, '2023-01-15');


-- Date - 15 -12 - 2025
-- join

create database prilearn01;
use prilearn01;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    city VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2)
);

INSERT INTO Customers (CustomerID, city, LastName, Email)
VALUES
    (1, 'Pankaj', 'mumbai', 'pankaj@codeswithpankaj.com'),
    (2, 'Nishant', 'pune', 'nishant@codeswithpankaj.com'),
    (3, 'Kiran', 'surat', 'kiran@codeswithpankaj.com'),
    (4, 'Tanvi', 'bhuj', 'tanvi@codeswithpankaj.com'),
    (5, 'Kritek', 'jaipur', 'kritek@codeswithpankaj.com');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
    (101, 1, '2023-01-15', 250.00),
    (102, 2, '2023-02-20', 120.50),
    (105, 5, '2023-03-10', 320.75),
    (107, 7, '2023-05-12', 210.00);
    
    
-- left join 

select * from customers;
select * from orders;
-- left join 
select customers.city,customers.email, orders.orderid , orders.totalamount
from customers left join orders on customers.customerid = orders.customerid; 

-- right join  
select customers.city,customers.email, orders.orderid , orders.totalamount
from customers right join orders on customers.customerid = orders.customerid; 

-- inner join
select customers.city,customers.email, orders.orderid , orders.totalamount
from customers inner join orders on customers.customerid = orders.customerid; 

-- full join 

select customers.city,customers.email, orders.orderid , orders.totalamount
from customers left join orders on customers.customerid = orders.customerid
union
select customers.city,customers.email, orders.orderid , orders.totalamount
from customers right join orders on customers.customerid = orders.customerid; 


-- truncate table 
use prilearn01;
select * from customers;
truncate table customers;
-- having 
-- view 
create view join_data as 
select customers.city,customers.email, orders.orderid , orders.totalamount
from customers left join orders on customers.customerid = orders.customerid
union
select customers.city,customers.email, orders.orderid , orders.totalamount
from customers right join orders on customers.customerid = orders.customerid; 
-- call views
select * from join_data;

-- useful function

use classicmodels;
select * from customers;
-- create a group with condition 
select country , count(country) as count_country
from customers group by country having count(country) > 5;

SELECT CURDATE();
