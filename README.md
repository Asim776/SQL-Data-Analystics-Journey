# SQL-Data-Analystics-Journey
Documenting my SQL &amp; Data Analytics journey with real-world practice queries in MySQL.

####### Level 1: Filtering & Pattern Matching (SELECT, WHERE, LIKE, DISTINCT)
1) HR Audit (Unique Roles): HR wants to see how many distinct job positions exist in the department without any duplicates. Retrieve all unique occupation values from the employee_salary table.

2) Email / Name Search (LIKE): The admin team is looking for an employee whose first_name starts with the letter 'A' or whose last_name contains the letter 'e'.

3) Seniority & Gender Filter: Management wants data only for Female employees whose age is 35 or older—display only first_name, last_name, and age.

4) High-Earner Target List: The finance team needs a list of employees whose salary is between 50,000 and 75,000 (inclusive of both values), and who are not 'City Manager'.

####### Level 2: Aggregation & Sorting (GROUP BY, ORDER BY)
1) Gender Breakdown: For an HR report, find out how many employees belong to each gender (COUNT) and what their average age (AVG) is.

2) Top Earners Ranking: The CEO wants to see who earns the most. Retrieve first_name, occupation, and salary for all employees, sorted from highest salary to lowest salary.

3) Department Budget Check (dept_id): Finance needs the total salary budget (SUM) and the maximum salary (MAX) for each department (dept_id). Arrange the results in descending order of total budget.

4)Duplicate / Shared Salaries: Check whether more than one person works in the same occupation—retrieve the employee count and average salary for each occupation.

####### Level 3: Combined Real-World Scenarios
1) Projected 10% Appraisal: HR wants a list of all employees earning less than 50,000 to give them a 10% raise. Display first_name, occupation, their current salary, and their new salary after the 10% raise, sorted from the lowest current salary to the highest.

2) Director-Level Filter: Retrieve the data of all employees whose occupation contains the word 'Director' (LIKE), sorted by salary in descending order.
