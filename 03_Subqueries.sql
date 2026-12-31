# Subqueries

-- 1. Write a query to find all employees whose salary is higher than the average salary of their respective departments using a correlated subquery.
select e1.name, e1.department, e1.salary
from employee e1 
where e1.salary > ( select avg(e2.salary) from employee e2
					where e2.department = e1.department );

-- 2. Write a query to find the second highest salary from an `Employee` table without using `LIMIT` or `TOP`.
# select salary from employees order by salary desc offset 1 this can be used only with limit without limit use nested query method ie >>
select max(salary) from employee 
where salary<(select max(salary) from employee);

-- 3. What is the difference between `ON DELETE CASCADE` and `ON DELETE SET NULL` when defining a foreign key? Provide DDL code for both.
 -- On delete is for telling SQL what to do with the child rows when parents rows are deleted 
 -- On delete cascade - deletes the matching child rows when parent rows are deleted
 Create table child_table (column1 dtype,
                           column2 dtype,
                           foreign key (column1) references parent_table(column1) on delete cascade;
                           
 -- On delete set null - Sets the matching child row as null when parent rows are deleted (only FK column values set to NULL)
 Create table child_table(column1 dtype,
						  column2 dtype,
                          foreign key(column1) references parent_table(column1) on delete set null;
 

-- 4. Write a nested subquery to find all employees who belong to departments located in 'New York'.
select e.* from employees e inner join department d on e.dep_id=d.dep_id
where d.location='New York';
#above crt it uses join but they asked for nested subquery so (without join)
select * from employees
where dep_id in ( select dep_id from department where location='New York');

-- 5. Fetch the employee details who have the minimum salary in the entire company using a nested subquery.
# select * from employee 
# where salary=min(salary); 
#one method it tried but wrong this one because it cant calculate it here it needs to be calculated separatly
select * from employee
where salary=(select min(salary) from employee); #if all details in one tale 

-- 6. Write a query to find employees who earn more than the average salary of the entire company.
select * from employee
where salary>(select avg(salary) from employee);

-- 7. Write a subquery inside a `FROM` clause (derived table) to calculate the average sales per region, then filter regions above rs.10,000.
select Region, avg_sales from
(select reg as "Region", avg(sales) as "avg_sales" from Sales
group by reg) as "Region_wise_avg"
where avg_sales > 10000;

-- 8. Write a query using a nested subquery with the `ALL` operator to find employees whose salary is greater than all employees in Department 10.
select * from employees
where salary > All(select salary from employees where dep_id = 10);

-- 9. Write a query using the `ANY` or `SOME` operator to find products priced higher than at least one product in the 'Electronics' category.
select * from product_details
where price > Any(select price from product_details where category="Electronics");

-- 10. Write a query to retrieve the customer who made the single largest transaction using a subquery in the `WHERE` clause.
select cust_name from orders
where transaction_amount=(select max(transaction_amount) from orders)

-- 11. Write a query using a inline scalar subquery in the `SELECT` list to display each employees name alongside the total employee count of their department.
select employee_name, department, (select count(*) from employee e2 where e2.department = e1.department ) from employee e1;
