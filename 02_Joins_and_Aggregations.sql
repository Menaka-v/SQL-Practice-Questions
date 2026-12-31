# Joins and aggregations

-- 1. How do you fetch records from the `Orders` table that do not have a matching record in the `Customers` table? Show the SQL query.
select o.* from orders o left join customers c on o.customer_id=c.customer_id
where c.customer_id is null;

-- 2. Retrieve the names of employees who work in the 'IT' department using an `INNER JOIN` between `Employees` and `Departments` tables.
select e.employee_name from employees e inner join department d on e.emp_id=d.emp_id
where d.department_name='IT';

-- 3. How do you perform a `LEFT JOIN` and filter out rows where the right tables primary key is `NULL`? What does this achieve?
select l.* from left_table l left join right_table r on l.customer_id=r.customer_id
where r.customer_id is null; #finds missing values from right table and gives null rows this is display that is achieved

-- 4. Find all customers who have placed more than 3 orders using a `GROUP BY`, `HAVING`, and a join between `Customers` and `Orders`.
select c.cust_id, c.cust_name from customer c inner join orders o on c.cust_id=o.cust_id
group by c.cust_id, c.cust_name
having count(o.order_id)>3;

-- 5. Retrieve all employees who earn more than their direct managers using a self-join.
select e1.name as "Employee",e1.salary as "Employee Name",e2.name as "Manager salary",e2.salary as "Manager salary" 
from Employee e1 join Employee e2 
on e1.manager_id = e2.emp_id
where e1.salary > e2.salary;
 
-- 6. Write a query using a `FULL OUTER JOIN` to list all students and all courses, showing unmatched records from both sides.
#Since we cant directly implement Full outer join in SQL acheiving the same out by using combination of Left+Union+Right joins
select * from Students s left join Courses c on s.Student_id = c.student_id
union
select * from Students s Right join Courses c on s.student_id = c.student_id;

-- 7. Write a query to find the department name that has the highest number of employees using a join and subquery.
select d.dep_name from department d left join employee e
on d.dep_id = e.dep_id
group by d.dep_id, d.dep_name
having count(*) =
(select max(Emp_count) from (select count(*) as "Emp_count" from employee
group by dep_id) as "dept_count" );

-- 8. Write a query using a `CROSS JOIN` between a `Colors` table and a `Sizes` table to generate all possible product combinations.
select * from colors cross join sizes;

-- 9. Write a query using a `RIGHT JOIN` to display all departments and the employees assigned to them, including departments with no employees.
select d.dep_name,e.emp_name from employee e right join department d on e.dep_id=d.dep_id;

-- 10. Write a query that joins three tables: `Customers`, `Orders`, and `OrderDetails`, to display customer names alongside the items they purchased.
select c.Cust_name as "Customer name", d.item_name as "Item name" 
from Customers c inner join Orders o 
on c.cust_id = o.cust_id
inner join OrderDetails d
 on o.order_id = d.order_id;

-- 11. Write a query to find all departments that do not have any employees assigned using a `LEFT JOIN`.
select d.dep_name from department d left join employee e on d.dep_id=e.dep_id
where e.emp_id is null;

-- 12. Write a query using `UNION` to combine distinct employee names from `Domestic_Branch` and `International_Branch` tables.
select emp_name from Domestic_Branch Union select emp_name from International_Branch;

-- 13. Write a query to find the total revenue generated per product category using an `INNER JOIN` between `Products`, `Orders`, and `Categories`.
select c.category_name as "category",sum(o.revenue) as "Total revenue" 
from Products p inner join Orders o 
 on p.prod_id = o.prod_id
inner join Categories c
 on p.category_id = c.category_id
group by c.category_name;

-- 14. Write a self-join query to list all employees along with their managers name. Display 'No Manager' for top-level executives.
select e1.name as "employee",COALESCE(e2.name,"No manager") as "manager" from employee e1 left join employee e2 
on e1.manager_id = e2.emp_id;

-- 15. Write a query joining `Employees`, `Projects`, and an junction table `EmployeeProjects` to list all active project assignments.
#for creating a junction table
create table EmployeeProjects (emp_id int, pro_id int, pro_status varchar(20),
                               primary key(emp_id,pro_id),
                               foreign key(emp_id)
                               references Employees(emp_id),
                               foreign key(pro_id)
                               references Projects(pro_id));
#Joining jt with other tables
select * from Employees e inner join EmployeeProjects ep
on e.emp_id = ep.emp_id
inner join Projects p 
on ep.pro_id = p.pro_id
where pro_status = "Active";
