/* Employee Workforce Analytics
Analyze workforce distribution, compensation, geographic presence, and employment patterns.
*/

USE workforce_analytics;


-- COMPENSATION ANALYSIS

-- Which employees earn above the overall average salary?
SELECT *
FROM salary_comparison
WHERE salary > average_salary
ORDER BY salary DESC;


-- WORKFORCE ANALYSIS

-- Which companies employ the most people?
SELECT company_name, COUNT(DISTINCT employee_id) AS total_employees
FROM employee_details
GROUP BY company_name
ORDER BY total_employees DESC;

-- GEOGRAPHIC ANALYSIS

--Which companies operate in multiple countries?
SELECT company_name, COUNT(DISTINCT location_country) AS country_count
FROM company_details
GROUP BY company_name
HAVING country_count > 1
ORDER BY country_count DESC;

-- EMPLOYMENT ANALYSIS

-- How many employees were hired each year?
SELECT YEAR(hire_date) AS hire_year, COUNT(employee_id) AS total_hired
FROM employee_details
GROUP BY hire_year
ORDER BY hire_year DESC;