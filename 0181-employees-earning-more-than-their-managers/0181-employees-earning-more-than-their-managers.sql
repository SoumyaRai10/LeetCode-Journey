# Write your MySQL query statement below
select name as employee
from employee
where salary > (
    select salary
    from employee as manager
    where manager.id = employee.managerid
)