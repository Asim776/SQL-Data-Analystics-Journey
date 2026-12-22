
USE parks_and_recreation;
#Level 1
#QUESTION1
SELECT DISTINCT occupation FROM  employee_salary;
#QUESTION2
SELECT first_name, last_name from employee_demographics 
where first_name LIKE 'A%' OR last_name LIKE '%e%';

#QUESTION3
SELECT first_name, 
last_name,
age
FROM employee_demographics
WHERE gender = 'Female' AND age >= 35;

#QUESTION4
SELECT * FROM employee_salary
WHERE salary BETWEEN 50000 AND 75000 AND occupation != 'City Manager';

#Level 2
#QUESTION1
SELECT gender, count(gender) AS Total_Emp_gender,
avg(age) AS average_age  FROM employee_demographics 
GROUP by gender;

#Question2
SELECT first_name, occupation, salary FROM employee_salary
order by salary desc;

#Question3
SELECT dept_id, sum(salary) AS total_salary_bugt, max(salary) AS max_salary
FROM employee_salary
group by dept_id
Order by total_salary_bugt DESC;

#QUESTION4
SELECT occupation, count(occupation) AS duplicate_occupation, avg(salary) AS average_salary
FROM employee_salary
GROUP BY occupation;

#Level 3
#Question1

SELECT first_name,
occupation, 
salary,
(salary * 10)/100 + salary AS upgraded_salary
FROM employee_salary
where salary < 50000
ORDER BY salary asc;

#Question2
SELECT *
FROM employee_salary
WHERE occupation like '%Director%'
ORDER BY salary desc;