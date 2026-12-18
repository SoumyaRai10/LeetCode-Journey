# Write your MySQL query statement below
select department.name as department,
employee.name as employee,
employee.salary as salary
from employee
join department 
on employee.departmentid = department.id
where 3> (
    select count(distinct employee2.salary)
    from employee as employee2
    where employee2.departmentid = employee.departmentid
    and employee2.salary > employee.salary
)