# DDL and Constraints

-- 1. Define a table named `Employees` with an `email` column that must be unique and cannot be empty.
create table employees(email varchar(100) unique not null);

-- 2. Write a DDL statement to create a `Products` table where the `price` column must always be greater than 0.
create table products (price int check(price>0));

-- 3. Create a `Department` table where `dept_id` is the primary key and automatically increments.
create table department (dept_id int AUTO_INCREMENT primary key);

-- 4. Write a statement to add a foreign key constraint to an existing `Orders` table that references the `Customers` table.
create table orders(cust_id int unique)
foreign key (cust_id) references customers  (cust_id) #normally this is done when table structure creation to alter existing is what is asked its in down
(OR)
alter table orders
add Constraint fk_orders_customers
foreign key (cust_id)
references customers (cust_id);

-- 5. Write a DDL script to create an `Enrollments` table with a composite primary key consisting of `student_id` and `course_id`.
create table Enrollments(
student_id int,
course_id int,
student_name varchar(20),
Primary key(student_id, course_id));

-- 6. How do you set a default value of `'Active'` for a `status` column when creating a `Users` table?
create table Users(Status varchar(50) default ('Active'));

-- 7. What is the difference between `ON DELETE CASCADE` and `ON DELETE SET NULL` when defining a foreign key? Provide DDL code for both.
 On delete is for telling SQL what to do with the child rows when parents rows are deleted 
 On delete cascade - deletes the matching child rows when parent rows are deleted
 Create table child_table (column1 dtype,
                           column2 dtype,
                           foreign key (column1) references parent_table(column1) on delete cascade;
                           
 On delete set null - Sets the matching child row as null when parent rows are deleted (only FK column values set to NULL)
 Create table child_table(column1 dtype,
						  column2 dtype,
                          foreign key(column1) references parent_table(column1) on delete set null;

-- 8. How do you modify an existing table to add a `CHECK` constraint ensuring an `age` column is 18 or older?
alter table employees
add constraint emp_age
check(age>=18);

-- 9. Create a table `Orders` with an `order_date` column that defaults to the current date/timestamp if no value is provided.
create table orders (order_date date default curdate());

-- 10. How do you drop a constraint from a table in SQL? Write the DDL syntax.
alter table employee
drop constraint age;

-- 11. Create a `Users` table where the `phone_number` column allows `NULL` values, but if a value is provided, it must be unique.
create table users (phone_no int unique);

-- 12. Write a DDL statement to create a table `Accounts` with an `account_type` column constrained to only allow values `'Savings'`, `'Checking'`, or `'Credit'`.
create table accounts(account_type varchar(50) check (account_type in ('Savings', 'Checking','Credit'))); #check ku oru () in ku () one

-- 13. How do you enforce a rule at the database level that a `start_date` must be before an `end_date` in a `Projects` table?
#when creatoing a new table
create table projects ( pro_id int,
                        project_name varchar(20),
                        Start_date date,
                        end_date date,
                        
                        Constraint date_check
                        check (Start_date < end_date));

#For existing table 
alter table projects
add Constraint date_check
check(Start_date < end_date);

-- 14. Create a table `OrderItems` where the combination of `order_id` and `item_id` is unique, and both reference their respective parent tables.
create table OrderItems (order_id int, item_id varchar(20), order_details varchar(50),
						 Constraint orderitems_constraint 
                         Unique (order_id, item_id),
                         foreign key(order_id)
                         references orders(order_id),
                         foreign key(item_id)
                         references items(item_id));

-- 15. How do you write a DDL command to rename a column in an existing table?
alter table employee
rename column age to emp_age;

-- 16. Create a table `Logins` with a foreign key referencing `Users(user_id)` that automatically deletes login records when a user is deleted.
create table Logins ( user_id int,
                      login_time time,
                      login_details varchar(30),
                      Foreign key (user_id)
                      references Users(user_id)
                      on delete cascade);

-- 17. Write a DDL command to alter a table and change a column’s data type while retaining a `NOT NULL` constraint.
alter table employee 
modify salary int not null;
#not null may or may not be needed there 

-- 18. Create a table `Inventory` with a `stock_quantity` column that cannot be negative and defaults to `0`.
create table inventory (stock_quantity int check (stock_quantity>=0) default 0);

-- 19. How do you add a `UNIQUE` constraint across two columns combined (e.g., `first_name` and `last_name`) on an existing table?
Alter table Students
Add constraint stud_unique_name
unique(first_name, last_name);

-- 20. What happens if you try to insert a `NULL` value into a column defined with a `DEFAULT` constraint versus a `NOT NULL` constraint?
  If we try to insert a null value into a default column, it will usually accept it. Because it takes it as a word. Not as an actual null But if we try to insert a null value, 
  the word null inside a nut null column, it will give error

-- 21. Create a '`Payments`' table where '`payment_id`' is the primary key and `amount` must be non-null and greater than zero.
create table payments (payment_id int primary key,amount int not null check (amount>0));

-- 22. How do you create a table as a copy of another tables structure including constraints?
create table copy_employees
like employees;
#Foreign key constraint can't be copied by this LIKE

-- 23. Write a DDL statement to drop a foreign key constraint without dropping the actual table or column.
alter table employee 
drop constraint dep_id; #may be foreign key constraint mentioned inside query
