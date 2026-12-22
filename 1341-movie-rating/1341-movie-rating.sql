# Write your MySQL query statement below
(select users.name as results
from movierating
join users on movierating.user_id = users.user_id
group by users.name
order by count(*) desc, users.name
limit 1)
union all
(select movies.title
from movierating
join movies on movierating.movie_id = movies.movie_id
where created_at like '2020-02%'
group by movies.title
order by avg(rating) desc, movies.title
limit 1)