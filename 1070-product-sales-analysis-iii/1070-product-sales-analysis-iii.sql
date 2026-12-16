# Write your MySQL query statement below
select
    sales.product_id,
    sales.year AS first_year,
    sales.quantity,
    sales.price
from sales
join (
    select
        product_id,
        min(year) as first_year
    from sales
    group by product_id
) as firstyear
on sales.product_id = firstyear.product_id
and sales.year = firstyear.first_year;