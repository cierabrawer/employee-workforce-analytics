/*Create reusable views for workforce reporting and compensation analysis.
*/

USE workforce_analytics;

    -- Information regarding our employees and their employment details.
CREATE OR REPLACE VIEW employee_details AS
SELECT
    employees.employee_id,
    employees.first_name,
    employees.last_name,
    employees.city,
    employees.state,
    employees.country,
    companies.company_name,
    companies.industry,
    employment.salary,
    employment.hire_date
FROM employees
JOIN employment
    ON employees.employee_id = employment.employee_id
JOIN companies
    ON employment.company_id = companies.company_id;

    -- Display employee details
SELECT *
FROM employee_details
ORDER BY last_name, first_name;

    -- Information regarding our companies ordered by industry, including locations.
CREATE OR REPLACE VIEW company_details AS
SELECT
    companies.company_id,
    companies.company_name,
    companies.industry,
    companies.founded_year,
    companies.website,
    company_locations.city AS location_city,
    company_locations.state AS location_state,
    company_locations.country AS location_country
FROM companies
LEFT JOIN company_locations
    ON companies.company_id = company_locations.company_id;

    -- Display company details
SELECT *
FROM company_details
ORDER BY industry, company_name;

    -- Information on company spending on employee salaries and the number of employees per company.
CREATE OR REPLACE VIEW company_salary_summary AS
SELECT
    companies.company_id,
    companies.company_name,
    COUNT(DISTINCT employment.employee_id) AS total_employees,
    ROUND(SUM(employment.salary), 2) AS total_salary,
    ROUND(AVG(employment.salary), 2) AS average_salary
FROM companies
JOIN employment
    ON companies.company_id = employment.company_id
GROUP BY companies.company_id, companies.company_name;

    --- Display company salary summary
SELECT *
FROM company_salary_summary
ORDER BY total_salary DESC;

    -- Information on employee salaries, from highest to lowest, along with average salary for comparison.
CREATE OR REPLACE VIEW salary_comparison AS
SELECT
    employees.employee_id,
    employees.first_name,
    employees.last_name,
    employment.salary,
    (SELECT ROUND(AVG(salary), 2) FROM employment) AS average_salary
FROM employees
JOIN employment
    ON employees.employee_id = employment.employee_id;

-- Retrieve all employee salary records, ordered by salary in descending order, for comparison with the average salary.
SELECT *
FROM salary_comparison
ORDER BY salary DESC;


