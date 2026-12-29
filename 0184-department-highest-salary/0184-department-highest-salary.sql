# Write your MySQL query statement below
select 
department.name as department,
employee.name as employee,
employee.salary as salary
from employee
join department
on employee.departmentid = department.id
where employee.salary = (
    select max(salary)
    from employee as e
    where e.departmentid = employee.departmentid
)