# Give me second highest salary of employee 10001 : 
# First lets rank the salaries of employee 10001 : 

WITH  cte1 AS (
SELECT
 e.emp_no,
 e.first_name,
 s.from_date,
 s.to_date,
 s.salary,
 DENSE_RANK() OVER(PARTITION BY e.emp_no ORDER BY s.salary DESC) as dense_rank_new
 FROM 
 employees as e 
 JOIN
 salaries as s 
 ON e.emp_no = s.emp_no
WHERE e.emp_no = 10001 
)
SELECT
* 
FROM 
cte1 
WHERE dense_rank_new = 2 
;


# Lets find the count of employees (Male) who's Max salary higher than the Average Salary : 

WITH cte1 AS (
SELECT
AVG(salary) as avg_salary
FROM 
salaries ) ,
cte2 AS (
SELECT
s.emp_no,
MAX(s.salary) as max_salary
FROM 
employees as e 
JOIN
salaries as s
ON e.emp_no = s.emp_no
WHERE e.gender = 'M'
GROUP by s.emp_no 
)
SELECT
SUM(CASE WHEN c2.max_salary > c1.avg_salary THEN 1 ELSE 0 END) as ct
FROM 
cte1 as c1
CROSS JOIN 
cte2 as c2 
;






