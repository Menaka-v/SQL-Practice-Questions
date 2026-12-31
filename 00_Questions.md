# SQL Practice Questions

This file holds the questions behind this repository: **50 interview-style SQL questions** and **14 window-function exercises** (64 in total).

Every question is answered in one of the four solution files below. The `00` in this file's name means it is the starting point; files `01` to `04` are the answers.

## Where to find the answers

| Solution file | Topic | Questions |
|---|---|---|
| [01_DDL_and_Constraints.sql](01_DDL_and_Constraints.sql) | Creating tables, constraints, ALTER | 2, 4, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 32, 34, 36, 39, 41, 43, 45, 47, 50 |
| [02_Joins_and_Aggregations.sql](02_Joins_and_Aggregations.sql) | Joins, UNION, GROUP BY | 3, 5, 8, 10, 12, 16, 18, 22, 26, 30, 33, 38, 40, 44, 48 |
| [03_Subqueries.sql](03_Subqueries.sql) | Nested, correlated and derived-table subqueries | 1, 6, 14, 20, 24, 28, 31, 35, 42, 46, 49 |
| [04_Window_Functions.sql](04_Window_Functions.sql) | Window functions | 37, and Window Q1 to Q14 |

---

## Part 1: 50 Interview SQL Questions

**Q1.** Write a query to find all employees whose salary is higher than the average salary of their respective departments using a correlated subquery.
*Answer in: 03_Subqueries.sql*

**Q2.** Define a table named `Employees` with an `email` column that must be unique and cannot be empty.
*Answer in: 01_DDL_and_Constraints.sql*

**Q3.** How do you fetch records from the `Orders` table that do not have a matching record in the `Customers` table? Show the SQL query.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q4.** Write a DDL statement to create a `Products` table where the `price` column must always be greater than 0.
*Answer in: 01_DDL_and_Constraints.sql*

**Q5.** Retrieve the names of employees who work in the 'IT' department using an `INNER JOIN` between `Employees` and `Departments` tables.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q6.** Write a query to find the second highest salary from an `Employee` table without using `LIMIT` or `TOP`.
*Answer in: 03_Subqueries.sql*

**Q7.** Create a `Department` table where `dept_id` is the primary key and automatically increments.
*Answer in: 01_DDL_and_Constraints.sql*

**Q8.** How do you perform a `LEFT JOIN` and filter out rows where the right table's primary key is `NULL`? What does this achieve?
*Answer in: 02_Joins_and_Aggregations.sql*

**Q9.** Write a statement to add a foreign key constraint to an existing `Orders` table that references the `Customers` table.
*Answer in: 01_DDL_and_Constraints.sql*

**Q10.** Find all customers who have placed more than 3 orders using a `GROUP BY`, `HAVING`, and a join between `Customers` and `Orders`.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q11.** Write a DDL script to create an `Enrollments` table with a composite primary key consisting of `student_id` and `course_id`.
*Answer in: 01_DDL_and_Constraints.sql*

**Q12.** Retrieve all employees who earn more than their direct managers using a self-join.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q13.** How do you set a default value of `'Active'` for a `status` column when creating a `Users` table?
*Answer in: 01_DDL_and_Constraints.sql*

**Q14.** Write a query to select the names of all products that have never been ordered, using an `EXISTS` or `NOT EXISTS` nested subquery.
*Answer in: 03_Subqueries.sql*

**Q15.** What is the difference between `ON DELETE CASCADE` and `ON DELETE SET NULL` when defining a foreign key? Provide DDL code for both.
*Answer in: 01_DDL_and_Constraints.sql*

**Q16.** Write a query using a `FULL OUTER JOIN` to list all students and all courses, showing unmatched records from both sides.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q17.** How do you modify an existing table to add a `CHECK` constraint ensuring an `age` column is 18 or older?
*Answer in: 01_DDL_and_Constraints.sql*

**Q18.** Write a query to find the department name that has the highest number of employees using a join and subquery.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q19.** Create a table `Orders` with an `order_date` column that defaults to the current date/timestamp if no value is provided.
*Answer in: 01_DDL_and_Constraints.sql*

**Q20.** Write a nested subquery to find all employees who belong to departments located in 'New York'.
*Answer in: 03_Subqueries.sql*

**Q21.** How do you drop a constraint from a table in SQL? Write the DDL syntax.
*Answer in: 01_DDL_and_Constraints.sql*

**Q22.** Write a query using a `CROSS JOIN` between a `Colors` table and a `Sizes` table to generate all possible product combinations.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q23.** Create a `Users` table where the `phone_number` column allows `NULL` values, but if a value is provided, it must be unique.
*Answer in: 01_DDL_and_Constraints.sql*

**Q24.** Fetch the employee details who have the minimum salary in the entire company using a nested subquery.
*Answer in: 03_Subqueries.sql*

**Q25.** Write a DDL statement to create a table `Accounts` with an `account_type` column constrained to only allow values `'Savings'`, `'Checking'`, or `'Credit'`.
*Answer in: 01_DDL_and_Constraints.sql*

**Q26.** Write a query using a `RIGHT JOIN` to display all departments and the employees assigned to them, including departments with no employees.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q27.** How do you enforce a rule at the database level that a `start_date` must be before an `end_date` in a `Projects` table?
*Answer in: 01_DDL_and_Constraints.sql*

**Q28.** Write a query to find employees who earn more than the average salary of the entire company.
*Answer in: 03_Subqueries.sql*

**Q29.** Create a table `OrderItems` where the combination of `order_id` and `item_id` is unique, and both reference their respective parent tables.
*Answer in: 01_DDL_and_Constraints.sql*

**Q30.** Write a query that joins three tables: `Customers`, `Orders`, and `OrderDetails`, to display customer names alongside the items they purchased.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q31.** Write a subquery inside a `FROM` clause (derived table) to calculate the average sales per region, then filter regions above Rs. 10,000.
*Answer in: 03_Subqueries.sql*

**Q32.** How do you write a DDL command to rename a column in an existing table?
*Answer in: 01_DDL_and_Constraints.sql*

**Q33.** Write a query to find all departments that do not have any employees assigned using a `LEFT JOIN`.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q34.** Create a table `Logins` with a foreign key referencing `Users(user_id)` that automatically deletes login records when a user is deleted.
*Answer in: 01_DDL_and_Constraints.sql*

**Q35.** Write a query using a nested subquery with the `ALL` operator to find employees whose salary is greater than all employees in Department 10.
*Answer in: 03_Subqueries.sql*

**Q36.** Write a DDL command to alter a table and change a column's data type while retaining a `NOT NULL` constraint.
*Answer in: 01_DDL_and_Constraints.sql*

**Q37.** Retrieve the top 3 highest-paid employees from each department using a correlated subquery or window functions.
*Answer in: 04_Window_Functions.sql*

**Q38.** Write a query using `UNION` to combine distinct employee names from `Domestic_Branch` and `International_Branch` tables.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q39.** Create a table `Inventory` with a `stock_quantity` column that cannot be negative and defaults to `0`.
*Answer in: 01_DDL_and_Constraints.sql*

**Q40.** Write a query to find the total revenue generated per product category using an `INNER JOIN` between `Products`, `Orders`, and `Categories`.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q41.** How do you add a `UNIQUE` constraint across two columns combined (e.g., `first_name` and `last_name`) on an existing table?
*Answer in: 01_DDL_and_Constraints.sql*

**Q42.** Write a query using the `ANY` or `SOME` operator to find products priced higher than at least one product in the 'Electronics' category.
*Answer in: 03_Subqueries.sql*

**Q43.** What happens if you try to insert a `NULL` value into a column defined with a `DEFAULT` constraint versus a `NOT NULL` constraint?
*Answer in: 01_DDL_and_Constraints.sql*

**Q44.** Write a self-join query to list all employees along with their manager's name. Display 'No Manager' for top-level executives.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q45.** Create a `Payments` table where `payment_id` is the primary key and `amount` must be non-null and greater than zero.
*Answer in: 01_DDL_and_Constraints.sql*

**Q46.** Write a query to retrieve the customer who made the single largest transaction using a subquery in the `WHERE` clause.
*Answer in: 03_Subqueries.sql*

**Q47.** How do you create a table as a copy of another table's structure including constraints?
*Answer in: 01_DDL_and_Constraints.sql*

**Q48.** Write a query joining `Employees`, `Projects`, and a junction table `EmployeeProjects` to list all active project assignments.
*Answer in: 02_Joins_and_Aggregations.sql*

**Q49.** Write a query using an inline scalar subquery in the `SELECT` list to display each employee's name alongside the total employee count of their department.
*Answer in: 03_Subqueries.sql*

**Q50.** Write a DDL statement to drop a foreign key constraint without dropping the actual table or column.
*Answer in: 01_DDL_and_Constraints.sql*

---

## Part 2: Window Function Practice (14 questions)

All of these are answered in [04_Window_Functions.sql](04_Window_Functions.sql).

### 1. Ranking window functions

Assume an `Employees` table with these columns: `emp_id`, `employee_name`, `department`, `salary`

**Window Q1 (ROW_NUMBER).** Write a query to assign a unique sequential number to each employee based on their salary, from highest to lowest, within each department.

**Window Q2 (RANK).** Write a query to rank employees based on their salary, from highest to lowest, within each department. Employees with the same salary should receive the same rank.

**Window Q3 (DENSE_RANK).** Write a query to rank employees based on their salary, from highest to lowest, within each department, without skipping rank numbers when salaries are tied.

### 2. Aggregate window functions

Assume a `Sales` table with these columns: `order_id`, `salesperson`, `region`, `sales_amount`

**Window Q4 (SUM).** Display each salesperson's sales amount along with the total sales amount generated by their respective region.

**Window Q5 (AVG).** Display each salesperson's sales amount along with the average sales amount of their respective region.

**Window Q6 (COUNT).** Display each salesperson's order details along with the total number of orders placed in their respective region.

**Window Q7 (MIN).** Display each salesperson's sales amount along with the lowest sales amount recorded in their respective region.

**Window Q8 (MAX).** Display each salesperson's sales amount along with the highest sales amount recorded in their respective region.

### 3. Value / navigation functions

Assume the same `Employees` table: `emp_id`, `employee_name`, `department`, `salary`

**Window Q9 (LAG).** Display each employee's salary along with the salary of the previous employee within the same department, ordered by salary from lowest to highest.

**Window Q10 (LEAD).** Display each employee's salary along with the salary of the next employee within the same department, ordered by salary from lowest to highest.

**Window Q11 (FIRST_VALUE).** Display each employee's salary along with the highest salary in their respective department.

**Window Q12 (LAST_VALUE).** Display each employee's salary along with the lowest salary in their respective department.

**Window Q13 (NTH_VALUE).** Display each employee's salary along with the second-highest salary in their respective department.

### 4. Distribution function

Assume the same `Employees` table.

**Window Q14 (NTILE).** Divide employees into four salary-based groups within each department, from lowest to highest salary. Display each employee's details and their assigned group number.
