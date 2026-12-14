/* Procedures for the Employee Workforce Analytics Database */

USE workforce_analytics;


-- Print the average salary for each company in a readable format.

DROP PROCEDURE IF EXISTS print_company_average_salary;

DELIMITER $$

CREATE PROCEDURE print_company_average_salary()
BEGIN

DECLARE comp_name VARCHAR(100);
DECLARE ave_sal DECIMAL(12,2);
DECLARE finished INTEGER DEFAULT 0;

DECLARE ave_sal_cursor CURSOR FOR
  SELECT company_name, average_salary
  FROM company_salary_summary
  ORDER BY company_name;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

OPEN ave_sal_cursor;

getAve: LOOP
  FETCH ave_sal_cursor INTO comp_name, ave_sal;

  IF finished = 1 THEN
    LEAVE getAve;
  END IF;

  SELECT CONCAT('Average salary for ', comp_name, ' is $', ave_sal) AS message;

END LOOP getAve;

CLOSE ave_sal_cursor;

END$$

DELIMITER ;

CALL print_company_average_salary();


-- Print the average salary for each industry in a readable format.

DROP PROCEDURE IF EXISTS print_industry_average_salary;

DELIMITER $$

CREATE PROCEDURE print_industry_average_salary()
BEGIN

DECLARE ind_name VARCHAR(100);
DECLARE ave_sal DECIMAL(12,2);
DECLARE finished INTEGER DEFAULT 0;

DECLARE ave_sal_cursor CURSOR FOR
  SELECT industry, ROUND(AVG(salary), 2) AS average_salary
  FROM employee_details
  GROUP BY industry
  ORDER BY industry;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

OPEN ave_sal_cursor;

getAve: LOOP
  FETCH ave_sal_cursor INTO ind_name, ave_sal;

  IF finished = 1 THEN
    LEAVE getAve;
  END IF;

  SELECT CONCAT('Average salary for ', ind_name, ' is $', ave_sal) AS message;

END LOOP getAve;

CLOSE ave_sal_cursor;

END$$

DELIMITER ;

CALL print_industry_average_salary();


-- Update the residential location of a specific employee.

DROP PROCEDURE IF EXISTS update_employee_location;

DELIMITER $$

CREATE PROCEDURE update_employee_location(
  IN person_id1 INT,
  IN new_city VARCHAR(50),
  IN new_state VARCHAR(50),
  IN new_country VARCHAR(50)
)
BEGIN

UPDATE employees
  SET employees.city = new_city,
      employees.state = new_state,
      employees.country = new_country
  WHERE employees.employee_id = person_id1;

END$$

DELIMITER ;


-- Remove an employee who has no existing employment records.

DROP PROCEDURE IF EXISTS remove_employee;

DELIMITER $$

CREATE PROCEDURE remove_employee(IN person_id2 INT)
BEGIN

IF EXISTS (
  SELECT 1
  FROM employment
  WHERE employment.employee_id = person_id2
) THEN

  SIGNAL SQLSTATE '45000'
  SET MESSAGE_TEXT = 'Employee has existing employment records';

ELSE

  DELETE FROM employees
  WHERE employees.employee_id = person_id2;

END IF;

END$$

DELIMITER ;