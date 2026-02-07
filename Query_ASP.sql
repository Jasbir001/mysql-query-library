create database companydb;
use companydb;

-- Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20)
);

-- Addresses
CREATE TABLE addresses (
    address_id INT PRIMARY KEY,
    customer_id INT,
    type VARCHAR(50),
    address TEXT,
    city VARCHAR(50),
    zip VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Departments
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department VARCHAR(50)
);

-- Employees
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    salary INT,
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Products
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

-- Orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Payments
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    method VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO customers (customer_id, name, email, phone) VALUES
(1, 'Alice Smith', 'alice@example.com', '9123456780'),
(2, 'Bob Johnson', 'bob@example.com', '9123456781'),
(3, 'Charlie Brown', 'charlie@example.com', '9123456782'),
(4, 'David Wilson', 'david@example.com', '9123456783'),
(5, 'Eve Davis', 'eve@example.com', '9123456784'),
(6, 'Frank Miller', 'frank@example.com', '9123456785'),
(7, 'Grace Lee', 'grace@example.com', '9123456786'),
(8, 'Henry Walker', 'henry@example.com', '9123456787'),
(9, 'Isabel Hall', 'isabel@example.com', '9123456788'),
(10, 'Jack Young', 'jack@example.com', '9123456789'),
(11, 'Karen Allen', 'karen@example.com', '9123456790'),
(12, 'Leo King', 'leo@example.com', '9123456791'),
(13, 'Mona Wright', 'mona@example.com', '9123456792'),
(14, 'Nina Scott', 'nina@example.com', '9123456793'),
(15, 'Oscar Green', 'oscar@example.com', '9123456794'),
(16, 'Paul Adams', 'paul@example.com', '9123456795'),
(17, 'Queen Baker', 'queen@example.com', '9123456796'),
(18, 'Ron Clark', 'ron@example.com', '9123456797'),
(19, 'Sara Lewis', 'sara@example.com', '9123456798'),
(20, 'Tom Harris', 'tom@example.com', '9123456799');

INSERT INTO addresses (address_id, customer_id, type, address, city, zip) VALUES
(1, 1, 'Billing', '123 Main St', 'Delhi', '110001'),
(2, 2, 'Shipping', '456 Lake Rd', 'Mumbai', '400001'),
(3, 3, 'Billing', '789 Hill St', 'Bangalore', '560001'),
(4, 4, 'Shipping', '321 River Rd', 'Kolkata', '700001'),
(5, 5, 'Billing', '654 Ocean Dr', 'Chennai', '600001'),
(6, 6, 'Shipping', '147 Sunset Blvd', 'Pune', '411001'),
(7, 7, 'Billing', '258 Sunrise Ln', 'Hyderabad', '500001'),
(8, 8, 'Shipping', '369 Meadow Way', 'Ahmedabad', '380001'),
(9, 9, 'Billing', '741 Pine Ave', 'Jaipur', '302001'),
(10, 10, 'Shipping', '852 Oak Rd', 'Lucknow', '226001'),
(11, 11, 'Billing', '963 Elm St', 'Nagpur', '440001'),
(12, 12, 'Shipping', '159 Cedar St', 'Surat', '395001'),
(13, 13, 'Billing', '753 Maple St', 'Patna', '800001'),
(14, 14, 'Shipping', '357 Birch Ln', 'Indore', '452001'),
(15, 15, 'Billing', '951 Spruce St', 'Bhopal', '462001'),
(16, 16, 'Shipping', '159 Redwood Rd', 'Thane', '400601'),
(17, 17, 'Billing', '357 Sequoia Dr', 'Rajkot', '360001'),
(18, 18, 'Shipping', '753 Palm St', 'Varanasi', '221001'),
(19, 19, 'Billing', '951 Banyan Rd', 'Amritsar', '143001'),
(20, 20, 'Shipping', '123 Peepal Ln', 'Kanpur', '208001');

INSERT INTO departments (department_id, department) VALUES
(1, 'Sales'),
(2, 'Marketing'),
(3, 'HR'),
(4, 'IT'),
(5, 'Finance');

INSERT INTO employees (employee_id, name, department_id, salary, hire_date) VALUES
(1, 'Amit Shah', 1, 40000, '2021-05-10'),
(2, 'Reena Singh', 2, 45000, '2022-01-15'),
(3, 'Nikhil Mehra', 3, 38000, '2023-02-20'),
(4, 'Tanvi Rao', 4, 55000, '2020-03-12'),
(5, 'Rajeev Joshi', 5, 60000, '2019-08-05'),
(6, 'Kritika Jain', 1, 42000, '2022-10-01'),
(7, 'Deepak Nair', 2, 47000, '2021-11-11'),
(8, 'Sneha Kulkarni', 3, 39000, '2023-06-18'),
(9, 'Aakash Patel', 4, 52000, '2020-09-30'),
(10, 'Priya Desai', 5, 61000, '2018-07-22'),
(11, 'Vikram Bhat', 1, 43000, '2021-12-02'),
(12, 'Meera Das', 2, 46000, '2023-03-14'),
(13, 'Anil Kapoor', 3, 40000, '2019-05-09'),
(14, 'Kavita Menon', 4, 53000, '2020-10-23'),
(15, 'Manoj Sinha', 5, 62000, '2022-08-30'),
(16, 'Sunita Verma', 1, 44000, '2021-04-19'),
(17, 'Tarun Ghosh', 2, 48000, '2020-12-06'),
(18, 'Bhavna Singh', 3, 41000, '2023-01-29'),
(19, 'Neeraj Rathi', 4, 54000, '2022-09-14'),
(20, 'Alka Gupta', 5, 63000, '2018-06-04');


INSERT INTO products (product_id, product_name, category, price, stock) VALUES
(1, 'Laptop Pro', 'Electronics', 799.99, 25),
(2, 'Shirt Max', 'Clothing', 29.99, 50),
(3, 'Book Lite', 'Books', 15.50, 120),
(4, 'Blender X', 'Home', 49.00, 15),
(5, 'Toy Truck', 'Toys', 10.00, 60),
(6, 'Camera X', 'Electronics', 399.00, 18),
(7, 'Jeans Pro', 'Clothing', 45.00, 40),
(8, 'Cookbook Max', 'Books', 20.00, 80),
(9, 'Vacuum X', 'Home', 150.00, 10),
(10, 'Puzzle Lite', 'Toys', 12.00, 70),
(11, 'Phone Max', 'Electronics', 899.00, 30),
(12, 'Jacket Pro', 'Clothing', 60.00, 22),
(13, 'Novel X', 'Books', 18.75, 65),
(14, 'Mixer Lite', 'Home', 75.00, 8),
(15, 'Action Figure', 'Toys', 25.00, 40),
(16, 'Tablet Max', 'Electronics', 299.99, 28),
(17, 'T-Shirt Lite', 'Clothing', 22.00, 55),
(18, 'Guidebook Pro', 'Books', 19.99, 70),
(19, 'Heater X', 'Home', 120.00, 12),
(20, 'Board Game', 'Toys', 35.00, 90);


INSERT INTO orders (order_id, product_id, customer_id, quantity, order_date) VALUES
(1, 1, 1, 1, '2024-05-10'),
(2, 2, 2, 2, '2024-05-11'),
(3, 3, 3, 3, '2024-05-12'),
(4, 4, 4, 1, '2024-05-13'),
(5, 5, 5, 2, '2024-05-14'),
(6, 6, 6, 1, '2024-05-15'),
(7, 7, 7, 1, '2024-05-16'),
(8, 8, 8, 2, '2024-05-17'),
(9, 9, 9, 1, '2024-05-18'),
(10, 10, 10, 1, '2024-05-19'),
(11, 11, 11, 1, '2024-05-20'),
(12, 12, 12, 2, '2024-05-21'),
(13, 13, 13, 2, '2024-05-22'),
(14, 14, 14, 1, '2024-05-23'),
(15, 15, 15, 3, '2024-05-24'),
(16, 16, 16, 1, '2024-05-25'),
(17, 17, 17, 2, '2024-05-26'),
(18, 18, 18, 1, '2024-05-27'),
(19, 19, 19, 2, '2024-05-28'),
(20, 20, 20, 1, '2024-05-29');


INSERT INTO payments (payment_id, order_id, amount, payment_date, method) VALUES
(1, 1, 799.99, '2024-05-10', 'Card'),
(2, 2, 59.98, '2024-05-11', 'UPI'),
(3, 3, 46.50, '2024-05-12', 'Cash'),
(4, 4, 49.00, '2024-05-13', 'NetBanking'),
(5, 5, 20.00, '2024-05-14', 'UPI'),
(6, 6, 399.00, '2024-05-15', 'Card'),
(7, 7, 45.00, '2024-05-16', 'Card'),
(8, 8, 40.00, '2024-05-17', 'UPI'),
(9, 9, 150.00, '2024-05-18', 'Cash'),
(10, 10, 12.00, '2024-05-19', 'NetBanking'),
(11, 11, 899.00, '2024-05-20', 'UPI'),
(12, 12, 120.00, '2024-05-21', 'Card'),
(13, 13, 37.50, '2024-05-22', 'Cash'),
(14, 14, 75.00, '2024-05-23', 'UPI'),
(15, 15, 75.00, '2024-05-24', 'Card'),
(16, 16, 299.99, '2024-05-25', 'UPI'),
(17, 17, 44.00, '2024-05-26', 'Cash'),
(18, 18, 19.99, '2024-05-27', 'NetBanking'),
(19, 19, 240.00, '2024-05-28', 'UPI'),
(20, 20, 35.00, '2024-05-29', 'Cash');

-- question 1 
select * from employees where salary <= 40000;

-- question 2
select * from employees where name like "S%";

-- question 3
select * from employees;
select * from employees where name like '_____%' ;

-- questions 4
select * from employees order by salary; 

-- questions 5

select * from employees order by salary desc;

--  questions 6

select * from customers;
select * from customers where phone in ("%96" ,"%98");

-- questions 7;
select * from employees where hire_date > "2020-01-01"; 
select * from employees;

-- questions 8

select * from products where price >100;

-- questions 9

select * from products order by price desc limit 5; 

-- questions 10

select * from payments;
select * from payments where method <> 'Cash';



-- 24 November 2025

-- Data types and Constraints
-- 1. primary key       2.  
 use company;
 
 create table employees (id int primary key, 
 naam varchar(70) not null, 
 email varchar(100) unique not null, 
 contact bigint, 
 salary decimal(10,3) check(salary>40000),
 age int check(age >= 20 and age <=59),
 date_of_joining date,
 department varchar(40) default "intern",
 position enum("Manager","Supervisor", "Employe")
 );
 
 
 insert into employees values( 1001, "Rohan", "rohan@gmail.com", 7449495663,  599334.88 , 30, "2025-12-18","", "Manager");
 
 select * from employees;

-- task 24 Nove ( not null)
-- students 
id		int			primary key
name	varchar		not null
age		int 		check>5 and <20
email 	varchar		not null
address	varchar 	  

departments
d_id	int 		priamry key
 name 	varchar		unique
 
 course
 c_id	int 		primary key
 name 	varchar	 	not null
 duration varchar	not null
 
 teacher 
 id 					primary key
 name		varchar 	not null
 email		varchar		unique not null
 contact	bigint
 age		int 		check >=25 & <60
 address	varchar;
 
 
 
 -- task solution 
 create database task24;
  use task24;
  
-- students
 
  create table students (stu_id int primary key not null, name varchar(25) not null, age int check(age>=5 and age<= 20) not null, email varchar(50) not null, address varchar(120) not null, fees  int check (fees >=2000 and fees <=4500));
drop table students;
insert into students values (101, "Aman", 12, "aman@gmail.com", "Delhi", 2100);
insert into students values (102, "Arpit", 13, "arpit@gmail.com", "Noida", 2300);
insert into students values (103, "Banty", 10, "banty@gmail.com", "Panchkula",2500);
insert into students values (104, "Chirag", 14, "chirag@gmail.com", "Delhi",2100);
insert into students values (105, "Devraj", 15, "devraj@gmail.com", "Pune",2000);
insert into students values (106, "Elisa", 14, "elisa@gmail.com", "Delhi",2500);
insert into students values (107, "Fatima", 16, "fatima@gmail.com", "chandigargh",2800);
insert into students values (108, "Gorav", 18, "gorav@gmail.com", "Hedrabad",3000);
insert into students values (109, "Isha", 15, "isha@gmail.com", "Delhi",3200);
insert into students values (110, "Jyoti", 1, "aman@gmail.com", "Delhi",4400);

select * from students;

use task24;
insert into students values(111,"Kapil",16,"kapil@gmail.com","Maharastra",2400),
(112,"Lalit",18,"lalit@gmail.com","Bangluru",2500),
(113,"Manpreet",17,"manpreet@gmail.com","Kerala",2700),
(114,"Pooja",18,"pooja@gmail.com","Odisha",2800),
(115,"Ravina",19,"ravina@gmail.com","Jaipur",3000);

-- departments
create table depart (d_id int primary key, name varchar(25) unique); 


insert into depart values ((201, "Science"),
(202, "Maths"),
(203, "Bio & Phy"),
(204, "Social Science"),
(205,"Art & Craft"),
(206, "Management"),
(207, "Cultural activities"),
(208, "Fees Management"), 
(209, "Offical Works"), 
(210, "Direactor"));

select * from depart;

--  course 
create table course (c_id int primary key, name varchar(20) not null, duration varchar(25) not null);

insert into course values( 301, "Social Education", "3 Months"),
( 302, "Artist", "9 Months"),
( 303, "Basic Automobile", "9 Months"),
( 304, "Craft & art", "6 Months"),
( 305, "Adv. Craft & art", "9 Months"),
( 306, "Basic Computer", "6 Months"),
( 307, "Inter. Computer", "9 Months"),
( 308, "Technology", "12 Months"),
( 309, "Teaching", "9 Months"),
( 310, "LLB", "12 Months");
select * from course;


--  teacher 
 create table teacher (T_id int primary key, 
 name varchar(30) not null, 
 email varchar(30) unique not null ,
 contact bigint, 
 age int  check( age >= 25 and age <= 58), 
 address varchar(45)); 
 
 insert into  teacher values 
 (401, "Rajesh Nimbiwal", "rajesh@gmail.com", 9034670346, 42 , "Dhani garan"),
 (402, "Jaswant Boora", "jaswant@gmail.com", 8324338322, 35, "Barwala"),
 (403, "Anil Kumar", "anil@gmail.com", 9340243222, 31, "Badhwar"),
 (404, "Ravinder Kumar", "ravinder@gmail.com", 9934443444, 36, "Hisar"),
 (405, "Sanjeev Misra", "sanjeev@gmail.com", 9053356533, 40, "Hisar"),
 (406, "Kusum", "kusum@gmail.com", 8903343403, 38, "Uklana"),
 (407, "Lilo Gupta", "lilo@gmail.com", 8902344023,32, "Barwala"),
 (408, "Ramkesh", "ramkesh@gmail.com", 8922390333, 32, "Gaipur"),
 (409, "Anchal", "Anchal@gmail.com", 8233373432, 34, "Dhani khan bahadur"),
 (410, "Priyanshy", "priyanshi@gmail.com", 8123895995, 20, "bang");
 
 insert into teacher values  (410, "Priyanshy", "priyanshi@gmail.com", 8123895995, 26, "bang");
 select * from teacher;

 
 
 -- 25 November 2025
-- Existing data & Existing Table ---> Updating
		 use task24;
-- 1.  rename
alter table stundentinfo rename to studentInfo; 

-- 2. column change

alter table studentInfo change column name First_Name varchar(25);

-- 3. column k datatype or contraints change krne k liye

alter table studentInfo modify column  age smallint, add constraint check (age>=5);

desc studentInfo;


-- 4. column add column 

alter table studentInfo add column fname varchar(45) unique;  

-- 5. deleting a column from table
alter table studentInfo drop column email;
 
 --  check every think about table 
 show create table studentInfo;
 describe studentInfo;
 
-- 6. adding and removing primary key
 alter table studentInfo add unique (email);
alter table studentinfo drop primary key;

-- 7  adding or removing default constraints;
alter table studentinfo alter age set default(18);
alter table studentinfo alter age drop  default;


-- 8. adding and removing check table
alter table studentinfo add constraint age check (age>=5);
alter table studentinfo drop check age;



select * from studentinfo;




-- 9.  to change the exiting data in the table 
--  for all rows




set sql_safe_updates = 0;   
-- safe  sql close
update studentinfo set fees= 3000; --  all update

 -- 10. to  update data for particular row 
 
  update studentinfo set fees = 2800 where stu_id= 104;
  update studentinfo set fees = 4000 where age > 18 ; 
  
  update studentinfo set fees = fees+500;
   select * from studentinfo;
  
  
  
  
--  updating multiple values at same time 

update studentinfo set fees = fees*0.9 and age = age+1;

 

-- error code: 3819 . check constraint 'studentinfo_chk_2' is violated.
use task24;

update studentinfo set fname ="Pawan kumar" where stu_id=116;

update studentinfo set fname ="Satibir kahlon" where stu_id=115;

update studentinfo set fees = 4000 where First_name="Anchal";







-- 26/11/2025
alter table course add column teach_by varchar(30);

-- case for update in table in single run  
update course set 
teach_by = case
when c_id= 301 then "Mohan Jaglan"
when c_id=302 then "Paviter"
when c_id = 303 then "Priyanka"
when c_id = 304 then "Rohan"
when c_id = 305 then "Krishan"
when c_id = 306 then "Rajesh"
when c_id =307 then "Diljeet"
when c_id =308 then "Sat Kumar"
when c_id = 309 then "Sushil Kumar "
when c_id = 310 then "Kusum goel"
else teach_by
end;






--  --------------------- DELETE ------------------------------
-- 1. DROP    completly delete 
-- 2. DELETE	 deleting data row wise 
-- 3. TRUNCATE      only data deleting only table structer keep
 
 
 --  drop
 drop database sys;
 
 
 -- truncate
 use company;
 truncate table employ;
 truncate table employees;
 
 
 --  delete
 use companydb;
 delete from payments where method="cash";
 delete from studentinfo where course="web development";
 delete from studentinfo where fees is null;
 

 
 
 
 
 -- ------------------ Pratice task 26/11/2025 ----------------------------------------
 
 
show variables like" sql_safe_updates";

-- 1 . change salary of employe where id is 3
use companydb;
update employees set salary= 50000 where employee_id=3;


-- 2.  employees salary increment 10%

update employees set salary = salary*1.1 where department_id = 2;


-- 3. change electronics to electronics and Gadgets 
update products set category = "Electronics & gadgets" where  category="Electronics";

-- 4. payments select method are card

select  * from payments where method= "card" and amount>500; 

-- 5.  delete customer id = 7

set sql_safe_updates = 0;   
alter table customers drop primary key;
delete from customers where customer_id = 7;


-- 6.  delete row where date = "2025-05-29"

delete from orders where order_date= "2024-05-28";
alter table orders drop primary key;
delete from orders  where order_id= 20;

-- pratice 

create database randmdb;
use randmdb;

create table table1(name varchar(35), age int , course varchar(15), fname varchar(50));

insert into table1 values ("Amit","17","Data Science","Dharmpal"),
("Rohan",18, "Data operator",'Rohtash'),
('Sandeep', 18,"Web devlop",'Balwant'),
('Sandeep',17,'Software Engi',"Rakesh"),
('Krish',18,'Software ..','Pnkaj');


create table table2(Id int, age int , course varchar(15), name varchar(50));

insert into table2 values (1,"17","Data Science","Dharmpal"),
(2,18, "Data operator",'Rohtash'),
(3, 18,"Web devlop",'Balwant'),
(4,17,'Software Engi',"Rakesh"),
(5,18,'Software ..','Pnkaj');


create table table3(Id int, age int , course varchar(15), name varchar(50));

insert into table3 values (301,"17","Data Science","Dharmpal"),
(302,18, "Data operator",'Rohtash'),
(303, 18,"Web devlop",'Balwant'),
(304,17,'Software Engi',"Rakesh"),
(305,18,'Software ..','Pnkaj');


select * from table1;
select * from table2;
select * from table3;


truncate table1;
set sql_safe_updates=0;
delete from table3 where id = 303;

select course,name from table3;


create table del ( name varchar(30),age int, fname varchar(40));

select * from del;

insert into del values ("Parmjeet", 19, 'Sandeep'),
("param", 18, 'Sandy'),
("Armjeet", 19, 'Rohtash'),
("Santosh", 17, 'Darvesh');

drop table del;

 alter table table2 add column email varchar(40); 
 
 
update table2 set
email = case
when id=1 then "dharmpal@gmail.com"
when id=2 then "abc@gmail.com"
when id=3 then "def@gmail.com"
when id=4 then "ghi@gmail.com"
when id=5 then "jkl@gmail.com" 
else email
end;



-- 27/11/2025  

-- functions
 -- mainly 3  type
 -- 1. String function
-- 		string function  upper, lower, concat, substr, right   left, lpad, rpad, trim , rtrim, ltrim
 -- 2. date function
 -- 3. numeric function
 -- 4. aggregate function
 
 
 select upper("Hello");
 
 use companydb;
 
 select upper(name) from customers;
 select lower(name) from customers;
 
 select concat("Hello ", "how " , " ARE ", "you " , "Dear JI ");
 
 select substr("Hello", 2,4);  -- 2 is starting index, 4 is no. of char that we want show 
 
 select replace("Hello", "l", "p");   -- replace the character
 
 select left("hello",4);   --  4 no of char show from left side  
 
 select right("database management", 10);  -- 10 no of char show from left side  
 
 select trim("      loper      ");    -- remove extra spacing 
 
 select ltrim("                 hlo"); -- remove extra spacing from left
 
 select rtrim("wdw wqe         "); 
 
 select length("Hello I am web  developer");  -- provide the length  
 
 
 select rpad("Hello", 10, '-');    -- full the right side length with filled somthing  
 
 select rpad("Hello", 15, 'Jasbir');
 
 select lpad("Hello", 15, '--');     -- full the left side length with filled somthing  
 
 select locate ("are", "Hello how are you"); -- provide location
 
 select length("HEllo");   -- count length
 
 
 -- ------- Nummeric function ----------------------
 
-- round , ceil , floor , truncate, abs, power/pow, sqrt , rand, abs, modules

select round(234.60); -- round of 

select truncate(4542332.334455, 2);   --  remove extra decimal points 

select ceil(255.36);  -- +1 remove the decimals

select floor(445.3);   --  remove the decimals

select power(3,4);  -- 3*3*3*3  power 

select sqrt(169);   -- sqaure root 

select rand();   -- generate a random number  

select abs(-123); -- return positive number 

select mod(15,4);  --  return remeinder modulus

select sign(-133);  -- show value is positive and negative 








-- Date function   curdate , curtime , now, sysdate, month, year

select curdate();
select current_date();  --  current date 

select curtime();    -- current time  

select now();     -- return date time 

select sysdate();   -- return date time 

select date(now());

select day(now());    -- return only date

select month(now()); --  return month 

select year(now());    -- return year

select minute(now());  -- return minutes

select second(now());

select hour(now());

select dayofweek(now());

select dayofmonth(now());

select dayofyear(now());

select datediff("2025-11-27", "2021-11-22");
select datediff(curdate(), "2021-11-22");

select adddate(curdate(), interval 2 day);
select adddate(curdate(), interval 2 month);




 
-- pratice  

 create database func;
  use func;
   create table str(name varchar(30), age int ,fname varchar(20), course varchar(10), course_id int);
   
   insert into str values ('Naman', 18,'Madan', 'Data Sci', 101 ),('Imran', 18,"Iqbal",'Web Dev',102),('toshani  ', 19,'Jagdish','Django',103),('Parmjeet',17,'Vijender','Web Dev',102),('Asha',20,'Sandeep','Python',104);

desc str; 
 select * from str;
 
 alter table str add column admission timestamp;
 
 set sql_safe_updates=0;
update str set admission = now() where name = "naman";
update str set admission = now() where name = "Parmjeet";

-- --------------string function 0------------------------ 
select upper(name) from str;
 
 update str set name = upper(name) ;
 
 select *from str;
 
 select left(name,4) from str;
 
 select right(course_id,2) from str;
 
 select length(name) from str;
 
 
 
 -- ----------- 
 
 update str set admission = curdate();

 alter table str drop column admission_time ;
 
 alter table str add column admission_time date;
 
  update str set admissiom_time = curtime();
  
  select day(admission) from str ;
  
  select month(admission) from str;
  
  select hour(admission) from str;
  
  
   update str set admission = now();
  
  select * from str ;
  desc str;
  
  insert into str (admission_time) values (now());
  -- select adddate(admission(), interval 6 month) from str;
  
  
 select * from str;


--  --------------- aggregate function --------- return a single output
-- count, sum, max, min, avg

 use companydb;
 
  select * from employees;

	select max(salary) from employees;
    
    
   select max(salary), min(salary), avg(salary) from employees;
   
   select min(salary) from employees;
   
   select avg(salary) from employees;
   
   select count(salary) from employees;
   select count(*) from employees;
   
   select sum(salary) from employees;
   
   select avg(salary) from employees where department_id=5;
   
   select department_id , sum(salary) from employees group by department_id;
   
   select department_id , avg(salary) from employees group by department_id;
   
   
   -- having
   
   select department_id, min(salary) from employees group by department_id having (min(Salary));
   
  select department_id , max(salary) from employees group by department_id having(max(salary)>40000);
  
  select department_id , max(salary) from employees group by department_id having(max(salary));
   
   -- alias  as 
   
select employee_id, department_id as Dept_id, name as Employe_name from employees;









use companydb;
 
select max(salary) from employees;

select sum(salary) from employees;

select min(salary) from employees;


-- 3. lowest salary in diff department 
select department_id as Depart_ID, count(department_id) as Employ_dp, min(salary) as Lowest_Salary from employees group by department_id;

-- 4.   use having employees greater than 5 employees
select department_id as Depart_id from employees group by department_id having count(department_id)>3;

-- 5 salary > than 2 lakh 

select department_id as Depart_id, sum(salary) as Total_Salary from employees group by department_id having sum(salary) > 200000;  
  

  

   -- 01/12/2025 
   
   
   -- ------------------foreign key ------------------------------
-- ek table ki primary key dusri table me rkhte hai   is purpose link krna ,,, ek table me only one priamry key hoti hai , foreign

-- cascade ---  parent m change kre to child tables m bhi change ho jaye;
-- on set null   --- 

show create table customers;


delete from customers where coustomer_id= 4;

update departments set department_id=101 where department_id= 1;

-- cascade method ko use kr k hmm parent table me change kre ge to automatic child(forgien) ki value update ho jaye ge 


 
-- 02/12/2025

-- Foreign key 

use companydb;

set sql_safe_updates=0;


use demodb;

 create table department(id int primary key ,department_Name varchar(60));
 
 insert into department values(101,"Sales"),(102,"Marketing"),(103,"Account"),(104,"IT"),(105,"HR");
 
 
 create table employees (id int primary key, 
 name varchar(100) not null, 
 email varchar(100) unique, 
 age int check (age>25 and age<60), 
 department_id int, hire date, 
 foreign key (department_id) references department(id));               -- sath me hee add kr do "on update cascade on delete set null" 
 
 
  insert into employees values(101,"SImran", "Simran@gmail.com",30,101,"2025-12-29");
  
  update department set id=1 where id=101;   
  
  select * from employees;
  select * from department;
  show create table employees;   -- help to drop forent key
  
  alter table employees drop foreign key employees_ibfk_1;    -- ye specific code desc tsble_name se mile ga 
  
  alter table employees add foreign key employees_ibfk_1 
  (department_id) references department(id) on update cascade;  -- cascade ko use krne k basd jo change hm parent table me krte ha wo automatic other tables me changes ho jate hai  
  
  
 --  on delete 
  alter table employees drop foreign key employees_ibfk_1;    -- ye specific code desc tsble_name se mile ga 
  
  alter table employees add foreign key employees_ibfk_1 
  (department_id) references department(id) on delete set null;     --  parent me delete kre pr complete row delete na ho delete krne pr null aa jaye
  
  
  desc employees;
  
  update department set id=1 where id =101;
  
   select * from employees;
   select * from department;
  
  
  
  
  
  
  
  
  -- sub query -----------------
  
use companydb;

  
   select * from employees;

 select * from employees where salary > (select avg(salary) from employees);   
 
 select * from customers;
 select * from addresses;
 
 select * from customers where customer_id in (
 select customer_id from addresses where city in ("Delhi","Mumbai"));  -- jb list return hone ho wha pr in ka use hota hai  
 
 
 
 -- pratice 
 use netmax;
 
 alter table student add primary key (roll);
 
 create table admission (name varchar(40), roll int, adm_no int,foreign key (roll) references student(roll));
 
 insert into admission values ( "Amit", 101,1011);  -- can't be change in this table foreign
 
 insert into student values ("Amit",101,"IT","Chandigarh"),("Rohsn",102, "Sale", "Mohali");
 
 insert into admission values ("Amit",101,1011);
 insert into admission values ("Rohan",102,1012);
 
 select * from admission;
 select * from student;
 
 alter table admission drop foreign key admission_ibfk_1;
 
 show create table admission;
 
 use companydb;

 select * from employees where salary < (select avg(salary) from employees);   
 
 
 select * from employees where salary > (select avg(salary) from employees);   
 
 select * from employees where salary <> (select avg(salary) from employees);   
 select * from employees where salary = (select min(salary) from employees);   
 select * from employees where salary = (select max(salary) from employees);   
 
 
  select * from products where category in (
 select category from products where category in ("Home")); 
 
 
 
 -- 03/12/2025
 
 -- JOINS ---->  
  -- 1. Inner Join  , 2. Left Join, 3. Right Join, 4. Cross JOin 5. Full JOIN(mysql full join ko support nhi krta)
  
   use companydb;
  select * from employees;
  --  inner Join
  select employees.employee_id, employees.name, employees.salary, departments.department from employees inner join departments on employees.department_id = departments.department_id;
  
  
  select e.employee_id, e.name, 
  e.salary, d.department from 
  employees e inner join 
  departments d
  on e.department_id = d.department_id;
  
  
  
  select * from customers;
  select * from addresses;
  
  select c.customer_id, c.name, a.address, a.city from customers c inner join addresses a on 
  c.customer_id = a. customer_id;
  
  
  select * from orders;
  select * from products;
  
  select p.product_name, 
  c.name, o.quantity, 
  o.order_date from products p 
  inner join orders o 
  on 
  p.product_id =  o.product_id 
  inner join
  customers c
  on 
  c.customer_id = o.customer_id;
  
  
  
  -- left join (left side all matching return else null) 
  select e.employee_id, e.name, 
  e.salary, d.department from 
  employees e left join 
  departments d
  on e.department_id = d.department_id;
  
  
    -- right join (left side all matching return else null) 
  select e.employee_id, e.name, 
  e.salary, d.department from 
  employees e right join 
  departments d
  on e.department_id = d.department_id;
  
  
  -- FUll Join union of both table 
  
  select e.employee_id, e.name, 
  e.salary, d.department from 
  employees e left join 
  departments d
  on e.department_id = d.department_id
  union
  select e.employee_id, e.name, 
  e.salary, d.department from 
  employees e right join 
  departments d
  on e.department_id = d.department_id;
  
  
  
  -- cross Join Cartisian PRoduct 
  
  
  -- pratice
  
  select * from products;
  select * from orders;
  select * from payments;
  
  use 
  
  select pr.product_name,pr.price,o.order_date,p.payment_date,p.method 
  from products pr
  inner join 
  orders o 
  on o.product_id = pr.product_id
  inner join 
    payments p 
  on pr.product_id = p.payment_id;
  
  
  
  
  -- 04/12/2025  Topic View
   
-- -  view:-  a type of virtual data   create view high_pay_employees as query   
-- its two types :---- 1. simple without group by having k bina bnti hai wo updates ho skti hai
					-- 2. aggregate function lgne k bad wo view can't be update 

select * from employees;

-- create view high_pay_employees as 

-- select * from employees where salary > 500; 


create view high_paid_employess as select * from employees where salary > 40000;
select * from high_paid_employess;
set sql_safe_updates =0;

update high_paid_employess set salary = 60000 where employee_id = 4;  
 -- new query 
 
 create or replace view high_paid_employees as select name, salary, hire_date from employees;
 select * from high_paid_employees;



-- 2.  
create view order_details as 
select pr.product_name,pr.price,o.order_date,p.payment_date,p.method 
  from products pr
  inner join 
  orders o 
  on o.product_id = pr.product_id
  inner join 
    payments p 
  on pr.product_id = p.payment_id;
  
  select * from order_details;
  
  update order_details set method = "UPI" where product_name= "Laptop Pro";
  
  
  -- 3.
 select * from departments;
 select * from employees;
 
 create view Dept_details as 
 select d.department_id, d.department, e.salary from 
 departments d inner join employees e  on d.department_id = e.department_id;
 
 
 -- max salary 
 create view max_salary as
 select d.department_id, d.department, max(e.salary) from 
 departments d inner join employees e  on d.department_id = e.department_id group by d.department_id, d.department;
 
  select * from Dept_details;
  select * from max_salary;
  
  update max_salary set department = "Accounts" where department ="Finance";
  
  
  -- ------------- delete remove
  drop view Dept_details;
  
  
  
--   triggers  automatic with other work   6 types
-- delete 
-- update
-- insert 
-- before
-- after


-- Task Question 

select * from products;

-- 1. p id , name 
select product_id, product_name from products;   

-- 2. product name and how many typw
select product_name, count(product_name) from products group by product_name;


-- 3. customer order
select * from customers;
select * from orders;
select * from products;

select c.name,o.product_id,p.product_name,p.category,o.quantity from 
customers c inner join orders o 
on 
c.customer_id = o.product_id 
inner join products p 
on p.product_id = o.product_id
having o.quantity > 1;

-- 4.  
 select * from customers;
select * from orders;
select * from products;
select * from addresses;

select c.customer_id, c.name,a.address, a.city 
from 
customers c 
inner join
addresses a
on
c.customer_id = a.customer_id 
where a.city="Delhi";



-- 5.  employees salary > avg(salary)
use companydb;
select * from employees;

select * from employees where salary > (select avg(salary) from employees);   


-- 6. max selling product

select * from products;
select * from orders;
 
 select p.product_name,p.product_id, p.category, max(o.quantity) from products p
 inner join 
 orders o
 on 
 o.product_id = p.product_id 
 group by o.product_id
 having max(o.quantity);
 



 
 
 
 
 
 -- 7 get the employees most hired recently in the company
 select * from employees;
 
 
 
 
 
 
 
 
 
 -- 8. create a view customer along with address only
 select * from customers;
 select * from addresses;
 
 create view bill_add  as
 select c.customer_id, c.name, a.type, a.city  from 
 customers c
 inner join
 addresses a 
 on 
 c.customer_id = a.customer_id 
 where a.type='Billing';
 
 select * from bill_add;

 




  

  
  
  
  
  
  
  


  
  




  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
  
  
  
  
  
  
  
  
  
  
 



   
   
   
   






 


 

  


 
 
 
 
 
 
 
 
 
 





