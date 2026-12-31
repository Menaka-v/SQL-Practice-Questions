Create database if not exists practicedb;

use practicedb;

-- DDL commands

create table Employee 
(Employee_id bigint primary key,
Name varchar(30) not null,
Gender varchar(15),
Age int check(age>18 and age<50),
Department varchar(50),
Salary int,
Email varchar(90) unique,
Mobile_no bigint unique,
Joining_date date,
City varchar(90) Default 'Tiruppur');
desc Employee;

create table Student
(Student_id int primary key,
Student_Name varchar(20) not null,
Gender ENUM('female','male','others'),
Age int check(age>18),
Course varchar(30) check(Course in('B.com','B.com CA','BBA','Bsc maths','B.com IT','B.com PA')),
Marks int check(Marks between 0 and 100));
desc Student;

create table product
(product_id int primary key,
product_name varchar(50) unique,
category varchar(50) not null,
brand varchar(50),
price int check(price>0),
stock_quantity int check(stock_quantity<>0));
desc product;
alter table product
modify stock_quantity int check(stock_quantity>=0);

create table Bank_account
(acc_no bigint primary key,
cust_name varchar(50),
account_type varchar(20) default 'savings account',
balance int check(balance>=0),
phone_no bigint unique);
desc Bank_account;

create table Hospital_patient
(patient_id int primary key,
patient_name varchar(60) not null,
gender varchar(50) check(gender in('Male','Female','Other')),
age int not null,
blood_group varchar(20),
disease varchar(150),
admitted_date date default (current_date));
desc hospital_patient;

create table Library_book
(book_id int primary key,
book_name varchar(150) not null,
author varchar(60),
category varchar(50) default ('general'),
price int not null,
availability_status varchar(50) default('available'));
desc library_book;

create table movies 
(movie_id int primary key,
movie_name varchar(90) not null,
language varchar(50) check(language in('tamil','english','malayalam','hindi','telugu')),
genre varchar(50) check(genre in('horror','action','rom-com','thriller','commercial','crime')),
release_year date not null, #wrong datatype
rating int check(rating between 1 and 10));
show columns from movies;#same result as desc 
alter table movies
modify release_year year not null;

create table company
(employee_id int primary key,
employee_name varchar(50) not null,
department varchar(50) default 'admin',
designation varchar(50),
salary int check (salary between 25000 and 200000),
email varchar(90) unique);
desc company;

create table vehicle
(vehicle_id int primary key,
vehicle_name varchar(20) not null,
brand varchar(20) not null,
model varchar(50),
manufacturing_year year check(manufacturing_year>=2000),
price int);
desc vehicle;

create table mobile
(mobile_id int unique,
brand varchar(20) not null,
model varchar(20),
color varchar(20) default 'single color',
price int check(price>0),
warranty_months varchar(20) default '12 month');
desc mobile;

#11.
alter table employee
add phone_no int unique;

#12.
alter table hospital_patient
modify blood_group varchar(25);

#13.
alter table employee
modify salary decimal(12,2);

#14.
alter table product
modify product_name varchar(200);

#15.
alter table employee
modify department varchar (55)not null;

#16.
rename column phone_no to mobile_number;
alter table employee
drop column mobile_no;

#17

#18.
rename table movies to film;

#19.
alter table hospital_patient
drop column Blood_group;

#20.
alter table mobile
drop column warranty_months;

#21.
truncate student table without deleting the structure but it doesnt have any data already
truncate table student;

#22.
drop table library_book;

#23.
alter table company
rename to employee_details;

#24.
alter table bank_account
modify balance decimal(15,2);

#25.
drop table vehicle;


-- DDL & DML COMMANDS (Movie Table)

#1.
CREATE TABLE movie(
Movie_ID INT PRIMARY KEY,
movie_name VARCHAR(100) NOT NULL,
genre VARCHAR(30),
language VARCHAR(20) CHECK(language IN('Tamil','English','Malayalam','Hindi')),
release_year YEAR DEFAULT '2026',
rating DECIMAL(2,1) CHECK(rating BETWEEN 1 AND 10),
ticket_price INT CHECK(ticket_price>=150),
director VARCHAR(50),
status VARCHAR(20) DEFAULT 'Available',
duration INT
);
 
#2.
INSERT INTO movie VALUES
(101,'Tangled','Animation','English',2021,8.2,250,'Nathan Greno','Available',100),
(102,'WALL-E','Animation','English',2022,8.4,250,'Andrew Stanton','Available',98),
(103,'Uthamaputhiran','Romance','Tamil',2021,7.1,180,'Mithran Jawahar','Available',169),
(104,'Barfi!','Drama','Hindi',2012,8.1,200,'Anurag Basu','Available',151),
(105,'Jana Nayagan','Action','Tamil',2026,8.5,250,'H. Vinoth','Available',165),
(106,'Leo','Action','Tamil',2023,7.8,220,'Lokesh Kanagaraj','Available',164),
(107,'June','Drama','Malayalam',2024,8.0,180,'Ahammed Khabeer','Available',142),
(108,'Kannum Kannum Kollaiyadithaal','Thriller','Tamil',2020,8.1,200,'Desingh Periyasamy','Available',162),
(109,'Dumbo','Adventure','English',2021,6.3,180,'Tim Burton','Available',96),
(110,'G-Force','Adventure','English',2022,5.1,170,'Hoyt Yeatman','Available',88),
(111,'Frozen','Animation','English',2023,7.4,220,'Chris Buck','Available',102),
(112,'Moana','Animation','English',2024,7.6,220,'Ron Clements','Available',107),
(113,'Coco','Animation','English',2021,8.4,250,'Lee Unkrich','Available',105),
(114,'Harry Potter and the Philosopher''s Stone','Fantasy','English',2001,8.2,250,'Chris Columbus','Available',152),
(115,'Interstellar','Sci-Fi','English',2014,8.7,300,'Christopher Nolan','Available',169),
(116,'3 Idiots','Comedy','Hindi',2009,8.4,200,'Rajkumar Hirani','Available',170),
(117,'Jailer','Action','Tamil',2023,8.3,250,'Nelson Dilipkumar','Available',168),
(118,'Amaran','Biography','Tamil',2024,8.5,220,'Rajkumar Periasamy','Available',170),
(119,'Premam','Romance','Malayalam',2015,8.3,200,'Alphonse Puthren','Available',156),
(120,'Om Shanti Oshana','Romance','Malayalam',2014,8.2,180,'Jude Anthany Joseph','Available',161),
(121,'Alaipayuthey','Romance','Tamil',2000,8.6,200,'Mani Ratnam','Available',155),
(122,'The Shawshank Redemption','Drama','English',2026,8.7,250,'Frank Darabont','Available',142),
(123,'Vikram','Action','Tamil',2022,8.4,250,'Lokesh Kanagaraj','Available',174),
(124,'Hridayam','Romance','Malayalam',2022,8.5,220,'Vineeth Sreenivasan','Available',172),
(125,'The Emoji Movie','Comedy','English',2021,1.0,155,'Tony Leondis','Available',86);

# EARLIER BEFORE DROPPING MOVIE TABLE I DID THIS MISTAKE AND IT MUST BE SOLVED OTHER WAY THAT I MENTIONED HERE must have used case but npt learned it, yet its the professional way of updating many things

ALTER TABLE movie
rename column duration to Duration_in_minutes;

#3.
select * from movie; 

#4.
select movie_name,genre,ticket_price from movie;

#5.
select * from movie
where genre='action';

#6.
select movie_name,release_year from movie 
where release_year>=2020;

#7.
select movie_name,ticket_price from movie
where ticket_price>=300;

#8.
select movie_name,director,rating from movie
where rating between 7.5 and 9.5;

#9.
select * from movie
where language in ('hindi','english');

#10.
select movie_name from movie
where movie_name like 'A%';

#11.
select movie_name from movie 
where movie_name like '%n';

#12.
select movie_name from movie
where movie_name like '%star%';
#give blank value as there is no movie with star word in it

#13.
select movie_name,ticket_price from movie
order by ticket_price asc;

#14.
select movie_name,rating from movie
order by rating desc;

#15.
SET SQL_SAFE_UPDATES=0;
update movie
set ticket_price=ticket_price+50
where genre='action';

#16.
update movie
set status='Unavailble'
where release_year<=2020;

#17.
update movie
set rating=9.2
where movie_id=105;

#18.
delete from movie
where status='Unavailble';

#19.
delete from movie
where movie_id=122;

#20
truncate table movie;

#24
select movie_name from movie
where release_year>2020;

#25
select movie_name from movie 
where ticket_price between 200 and 500;

#27
select movie_name,language from movie
where language not in('malayalam');

#28
select movie_name,genre from movie
where genre not in('comedy','drama');

#29
select movie_name from movie
where director is null;
#no such movie exists in my dataset so no output

#30
select movie_name from movie
where director is not null;
#order by rating asc; summa potu patha

#34
select movie_name from movie 
where length(movie_name)=5;

-- Concat
select movie_name,concat(movie_name,' ','directed by',' ',director) as 'Movie info' from movie
where movie_id in (101,110);

-- Replace
update movie #if used update it changes data itself
set movie_name='LEO'
where movie_name='Leo';

-- Upper
select movie_name,upper(movie_name) from movie #if select is used data in table will not change only uppder happens when this query is executed ie only change while viewing
where movie_id=101 or movie_id=110;

-- Lower
update movie
set movie_name=lower(movie_name)
where movie_id=102;

#37
select count(movie_name) from movie;

#38
select max(ticket_price) as Max_ticket_price,
min(ticket_price) as Min_ticket_price as "price-range",
avg(ticket_price) as avg_ticket_price from movie;

#39
select genre,count(movie_name) from movie
group by genre;

#40
select language,avg(ticket_price) from movie
group by language;

#41
select genre,max(rating) from movie
group by genre;

#42
select language,min(ticket_price) from movie
group by language;

#43
select genre,sum(ticket_price) from movie
group by genre;