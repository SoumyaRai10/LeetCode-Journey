CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
   declare offset_value int;
   set offset_value = n-1;
  RETURN (
      # Write your MySQL query statement below.
      select distinct salary from employee
      order by salary desc
      limit offset_value,1
  );
END