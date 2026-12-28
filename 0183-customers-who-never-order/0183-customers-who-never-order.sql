# Write your MySQL query statement below
select name as Customers
from customers
left join orders
on customers.id=orders.CUSTOMERid
where orders.customerid is null