USE parks_and_recreation;
SELECT * FROM employee_demographics;
SELECT * FROM employee_salary;

# ---- LEVEL#1--------
# ---- Question#1
SELECT occupation, avg(salary) AS avg_salary
FROM employee_salary
GROUP BY occupation
Having avg_salary > 60000;

# ---- Question#2
SELECT gender, count(employee_id) AS Employees
FROM employee_demographics 
GROUP BY gender
Having Employees > 6;

# ---- Question#3
SELECT first_name, salary,
occupation
FROM employee_salary 
ORDER BY salary desc 
LIMIT 3; 

# ---- LEVEL#2--------
# ---- Question#1

SELECT e.first_name, 
e.last_name, 
e.age,
s.occupation,
s.salary
 FROM employee_demographics e
INNER JOIN employee_salary s 
	ON e.employee_id = s.employee_id;
    
# ---- Question#2
SELECT * FROM 
employee_salary s
LEFT JOIN 
parks_departments d
	ON s.dept_id  = d.department_id;
    
# ---- LEVEL#3--------
# ---- Question#1
SELECT d.department_name, sum(s.salary) AS total_income FROM 
employee_salary s
LEFT JOIN 
parks_departments d
	ON s.dept_id  = d.department_id
GROUP BY d.department_name
HAVING total_income >  100000
ORDER BY total_income DESC;

# ---- Question#2
SELECT e.first_name, 
e.age, 
s.occupation, 
s.salary FROM employee_demographics e

INNER JOIN employee_salary s
	ON e.employee_id = s.employee_id
	WHERE age > 40
    ORDER BY s.salary DESC
    LIMIT 1;
   







