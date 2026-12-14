# Write your MySQL query statement below
select
    user_id,
    name,
    mail
from Users
where binary mail like '%@leetcode.com'
and mail REGEXP '^[A-Za-z][A-Za-z0-9_.-]*@leetcode[.]com$';