# Write your MySQL query statement below
select person_name from queue
where turn = (
    select max(turn) from queue
    where turn in(
        select turn from queue where(
            select sum(weight) from queue as q2
            where q2.turn <= queue.turn
        ) <= 1000
    )
)