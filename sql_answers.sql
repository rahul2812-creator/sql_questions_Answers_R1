Write a query to calculate the average age of employees in each department.
select d.name,avg(e.age) as avg_Age from employees e join departments d on e.department_id=d.id group by d.name
Output:
+------------+---------+
| name       | avg_Age |
+------------+---------+
| IT         | 37.5500 |
| HR         | 38.4000 |
| Finance    | 41.4500 |
| Marketing  | 41.4000 |
| Operations | 38.5500
Write a query to find the department with the highest number of employees whose age is above 40.

select d.name,count(*) as  highest_no from employees e join departments d on e.department_id=d.id where e.age>40 group by d.name order by highest_no desc limit 1
| name       | highest_no |
+------------+------------+
| Operations |        101 |
+------------+------------+
Write a query to retrieve the count of employees who have in joined in last 100 days.
select count(*) from employees where joining_date>=date_sub(curdate(), interval 100 DAY)
+----------+
| count(*) |
+----------+
|     100 |
+----------+

Write a query to update the joining date of all employees in the HR department to the yesterday.
UPDATE employees e join departments d on e.department_id=d.id set joining_date=date_sub(curdate(), interval 1 DAY) where d.name='HR'

Write a query to retrieve the count of employees who have in joined in last 100 days.
select count(*) from employees where joining_date>=date_sub(curdate(), interval 100 DAY)
| count(*) |
+----------+
|      280 |
+----------+

