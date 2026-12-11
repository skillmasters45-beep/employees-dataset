USE employees ; 

SELECT * FROM employees ;

SELECT * FROM salaries ; 

# Give row number for salary column from highest salary down to lowest salary :

SELECT
e.emp_no, e.first_name, s.salary, e.gender, 
ROW_NUMBER() OVER(ORDER BY s.salary DESC) as row_num 
FROM 
employees as e 
JOIN
salaries as s 
ON e.emp_no = s.emp_no
;

# explain partition by clause inside over() and using order by clause :

SELECT
e.emp_no, e.first_name, s.salary, e.gender, 
ROW_NUMBER() OVER(PARTITION BY e.gender ORDER BY s.salary DESC) as row_num
FROM
employees as e 
JOIN
salaries as s
ON e.emp_no = s.emp_no
;

# difference between each cases using over(), over(order by) and over(Parititon by order by)

SELECT
e.emp_no, e.first_name, s.salary, e.gender, 
ROW_NUMBER() OVER() as row_num,
ROW_NUMBER() OVER(ORDER BY s.salary DESC) as row_num1,
ROW_NUMBER() OVER(PARTITION BY e.gender ORDER BY s.salary DESC) as row_num2
FROM
employees as e 
JOIN
salaries as s
ON e.emp_no = s.emp_no
ORDER BY row_num1
;

# Explain difference between Group By and Partition By
# -----------------------------------------------------------------#


# RANK() DENSE_RANK()

#insert duplicate salary details into salary table:

INSERT INTO salaries VALUES
   (10001,62102,'1986-06-26','1987-06-26'),
   (10001,62102,'1986-06-26','1987-06-26');

SELECT
* FROM 
salaries 
where emp_no = 10001 
ORDER BY salary ; 

# Compare RANK() and DENSE_RANK() : 

SELECT
   e.emp_no,
   e.first_name,
   s.salary,
   RANK() OVER(PARTITION BY e.emp_no ORDER BY s.salary ASC) as rank_new,
   DENSE_RANK() OVER(PARTITION BY e.emp_no ORDER BY s.salary ASC) AS dense_rank_new
FROM
employees as e 
JOIN
salaries as s 
ON e.emp_no = s.emp_no
WHERE e.emp_no = 10001 ; 

# compare ROW_NUMBER() RANK() DENSE_RANK() :

SELECT
   e.emp_no,
   e.first_name,
   s.salary,
   ROW_NUMBER() OVER(PARTITION BY e.emp_no ORDER BY s.salary ASC) as row_num, 
   RANK() OVER(PARTITION BY e.emp_no ORDER BY s.salary ASC) as rank_new,
   DENSE_RANK() OVER(PARTITION BY e.emp_no ORDER BY s.salary ASC) AS dense_rank_new
FROM
employees as e 
JOIN
salaries as s 
ON e.emp_no = s.emp_no
WHERE e.emp_no = 10001 ; 


# Get details of all the employees department wise and rank their salary with highest salary as rank 1 :

SELECT
  e.emp_no,
  e.first_name,
  d.dept_name,
  s.salary,
  RANK() OVER(PARTITION BY d.dept_name ORDER BY s.salary DESC) as salary_rank,
  DENSE_RANK() OVER(PARTITION BY  d.dept_name ORDER BY s.salary DESC) as dense_salary_rank
FROM
employees as e 
JOIN
dept_emp as de
ON e.emp_no = de.emp_no
JOIN 
departments as d
ON d.dept_no = de.dept_no
JOIN
salaries as s 
ON s.emp_no = de.emp_no
;

# Lead() and LAG()
# Get the current salary and the previous salary of an employees:
SELECT
emp_no,
from_date,
to_date,
salary,
LAG(salary) OVER(PARTITION BY emp_no ORDER BY from_date) as prev_salary
FROM 
salaries 
;

# Get the salary increment details of the Employees : 
# we will take employee - 10001 as an example , 

SELECT
emp_no,
from_date,
to_date,
salary,
LAG(salary) OVER(PARTITION BY emp_no ORDER BY from_date) as prev_salary,
salary - LAG(salary) OVER(PARTITION BY emp_no ORDER BY from_date) as increment
FROM 
salaries
WHERE emp_no = 10001
ORDER BY from_date ; 

# LEAD() and LAG() : 
SELECT
emp_no,
from_date,
to_date,
salary,
LAG(salary) OVER(PARTITION BY emp_no ORDER BY from_date) as prev_salary,
LEAD(salary) OVER(PARTITION BY emp_no ORDER BY from_date) as next_salary
FROM 
salaries 
where emp_no = 10001 
;



## Aggregate Function : 
# Get the average salary department wise:
USE employees ; 
SELECT * FROM salaries ; 
SELECT * FROM dept_emp ; 
SELECT * FROM departments ; 

SELECT
   s.emp_no,
   d.dept_no,
   s.salary,
   AVG(s.salary) OVER(PARTITION BY d.dept_no ) as avg_dept_salary
FROM 
salaries as s 
JOIN
dept_emp as d
ON s.emp_no = d.emp_no
;   


# we will find the running total or cumulative total of salary employee wise:
# We will take emp_no 10001 as an example : 

SELECT
e.emp_no,
s.from_date,
s.to_date,
s.salary,
SUM(s.salary) OVER(ORDER BY s.from_date ASC) as running_total
FROM 
employees as e 
JOIN 
salaries as s 
ON e.emp_no = s.emp_no
WHERE e.emp_no = 10001 ; 

# For All Employees :
SELECT
e.emp_no,
s.from_date,
s.to_date,
s.salary,
SUM(s.salary) OVER(PARTITION BY e.emp_no ORDER BY s.from_date ASC) as running_total
FROM 
employees as e 
JOIN 
salaries as s 
ON e.emp_no = s.emp_no
 ; 


# Lets compare the min, max and Avg salary of employees :  

SELECT
e.emp_no,
s.from_date,
s.to_date,
s.salary,
MIN(s.salary) OVER(PARTITION BY e.emp_no) as min_salary,
MAX(s.salary) OVER(PARTITION BY e.emp_no) as max_salary,
AVG(s.salary) OVER(PARTITION BY e.emp_no) as avg_salary
FROM
employees as e 
JOIN
salaries as s
ON e.emp_no = s.emp_no
;






















