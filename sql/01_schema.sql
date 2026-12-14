/*
SQL script to create the schema for the workforce_analytics database.
This script defines the structure of the database, including tables for employees, companies, employment records,
company locations, and management relationships.
*/

CREATE DATABASE IF NOT EXISTS workforce_analytics;
USE workforce_analytics;

 -- Table for employee records
CREATE TABLE employees (
	employee_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	street VARCHAR(100),
	city VARCHAR(50) NOT NULL,
    state VARCHAR(50),
    country VARCHAR(50) NOT NULL,

	PRIMARY KEY (employee_id)
);

 -- Table for company records
CREATE TABLE companies (
    company_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    industry VARCHAR(50) NOT NULL,
    founded_year YEAR,
    website VARCHAR(255),

    PRIMARY KEY (company_id)
);

 -- Table for employment records
CREATE TABLE employment (
	employment_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
	employee_id INT UNSIGNED NOT NULL,
	company_id INT UNSIGNED NOT NULL,
	salary DECIMAL(12,2) NOT NULL CHECK (salary >= 0),
    hire_date DATE NOT NULL,

	PRIMARY KEY (employment_id),
	FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

 -- Table for locations of companies
CREATE TABLE company_locations (
    location_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
	company_id INT UNSIGNED NOT NULL,
	city VARCHAR(50) NOT NULL,
    state VARCHAR(50),
    country VARCHAR(50) NOT NULL, 

	PRIMARY KEY (location_id),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

 -- Table for management relationships
CREATE TABLE management (
    employee_id INT UNSIGNED NOT NULL,
    manager_id INT UNSIGNED NOT NULL,

    PRIMARY KEY (employee_id, manager_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    CHECK (employee_id != manager_id)
);
	
