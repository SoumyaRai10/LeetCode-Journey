# Write your MySQL query statement below
select
    Products.product_name,
    SUM(Orders.unit) as unit
from Products
join Orders
on Products.product_id = Orders.product_id
where Orders.order_date >= '2020-02-01'
and Orders.order_date < '2020-03-01'
group by Products.product_id, Products.product_name
having SUM(Orders.unit) >= 100;