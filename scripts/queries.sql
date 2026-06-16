-- a. Maximum salary for each employee
SELECT employee_id, MAX(amount) AS max_salary
FROM salaries
GROUP BY employee_id;

-- b. Average salary for each organisation
SELECT organisation_id, AVG(amount) AS avg_salary
FROM salaries
GROUP BY organisation_id;
