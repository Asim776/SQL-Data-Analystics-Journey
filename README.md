# SQL-Data-Analytics-Journey
Documenting my SQL & Data Analytics journey with real-world practice queries in MySQL.

---

## 1. `SQL_BASICS.sql`
Practicing core filtering, pattern matching, aggregation, and sorting using the `parks_and_recreation` database (`employee_demographics`, `employee_salary`).

### Level 1: Filtering & Pattern Matching (`SELECT`, `WHERE`, `LIKE`, `DISTINCT`)
1. **HR Audit (Unique Roles):** HR wants to see how many distinct job positions exist in the department without any duplicates. Retrieve all unique `occupation` values from the `employee_salary` table.
2. **Email / Name Search (`LIKE`):** The admin team is looking for an employee whose `first_name` starts with the letter `'A'` or whose `last_name` contains the letter `'e'`.
3. **Seniority & Gender Filter:** Management wants data only for **Female** employees whose `age` is 35 or older—display only `first_name`, `last_name`, and `age`.
4. **High-Earner Target List:** The finance team needs a list of employees whose `salary` is between **50,000 and 75,000** (inclusive of both values), and who are not `'City Manager'`.

### Level 2: Aggregation & Sorting (`GROUP BY`, `ORDER BY`)
1. **Gender Breakdown:** For an HR report, find out how many employees belong to each `gender` (`COUNT`) and what their average `age` (`AVG`) is.
2. **Top Earners Ranking:** The CEO wants to see who earns the most. Retrieve `first_name`, `occupation`, and `salary` for all employees, sorted from highest salary to lowest salary.
3. **Department Budget Check (`dept_id`):** Finance needs the total salary budget (`SUM`) and the maximum salary (`MAX`) for each department (`dept_id`). Arrange the results in descending order of total budget.
4. **Duplicate / Shared Salaries:** Check whether more than one person works in the same `occupation`—retrieve the employee count and average salary for each `occupation`.

### Level 3: Combined Real-World Scenarios
1. **Projected 10% Appraisal:** HR wants a list of all employees earning less than 50,000 to give them a 10% raise. Display `first_name`, `occupation`, their current `salary`, and their new salary after the 10% raise, sorted from the lowest current salary to the highest.
2. **Director-Level Filter:** Retrieve the data of all employees whose `occupation` contains the word `'Director'` (`LIKE`), sorted by `salary` in descending order.

---

## 2. `SQL_HAVING_LIMIT_JOINS.sql`
Practicing post-aggregation filtering, top-N limits, and table joins using the `parks_and_recreation` database (`employee_demographics`, `employee_salary`, `parks_departments`).

### Level 1: `HAVING` & `LIMIT`
1. **High-Cost Roles (`HAVING`):** Finance wants to see only the `occupation` groups whose average salary is greater than 60,000. Return `occupation` and the average salary.
2. **Large Gender Groups (`HAVING`):** HR wants to check which `gender` groups have more than 4 employees. Return `gender` and the employee count.
3. **Top 3 Earners (`ORDER BY` + `LIMIT`):** Management wants the top 3 highest-paid employees—display `first_name`, `occupation`, and `salary`.

### Level 2: `INNER JOIN` & `LEFT JOIN`
4. **Matched Employee Profiles (`INNER JOIN`):** Join `employee_demographics` and `employee_salary` on `employee_id`. Return `first_name`, `last_name`, `age`, `occupation`, and `salary` only for employees who exist in both tables.
5. **All Employees & Their Departments (`LEFT JOIN`):** HR wants a full list of every employee from `employee_salary` along with their `department_name` from `parks_departments` (matching `dept_id` to `department_id`), keeping employees with no assigned department (`NULL`).

### Level 3: Combined (`JOIN` + `GROUP BY` + `HAVING` + `LIMIT`)
6. **Department Salary Report:** Join `employee_salary` with `parks_departments` (`LEFT JOIN`) to show each `department_name` and its total salary (`SUM`). Filter with `HAVING` to show only departments with a total salary above 100,000, sorted from highest to lowest.
7. **Highest-Paid Employee Over 40:** Join `employee_demographics` and `employee_salary` (`INNER JOIN`), filter for employees with `age > 40`, and return the single highest-paid employee (`first_name`, `age`, `occupation`, `salary`).
