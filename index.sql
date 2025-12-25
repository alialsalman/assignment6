 CREATE DATABASE company_db ;

 CREATE TABLE employees(
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    manager_id INT,
    city VARCHAR(50)
);


INSERT INTO employees (emp_name, department, salary, manager_id, city) 
VALUES
("Noor", "HR", 50000, 3, "Beirut"),
("Hassan", "IT", 60000, 4, "Baalback"),
("Hady", "HR", 70000, NULL, "Beirut"),
("Ali", "IT", 80000, NULL, "Tripoli"),
("Mouhammad", "Sales", 45000, 6, "Saida"),
("Zayn", "Sales", 65000, NULL, "Beqaa");

/* Display all distinct departments from the employees table.*/
SELECT DISTINCT department
FROM employees;

/*. Display employee names and salaries where salary is greater than 50,000 AND the employee
belongs to either the IT or HR department.*/
SELECT emp_name, salary
FROM employees
WHERE salary > 50000
AND department IN ("IT" , "HR");

/*Display the names of employees whose names start with the letter 'H'.*/
 SELECT emp_name
FROM employees
WHERE emp_name LIKE "%H";

/*Display the top 3 highest paid employees.*/
SELECT emp_name , salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

/*Display the total salary paid department-wise.*/
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;


/*Display the total salary paid department-wise along with the grand total.*/
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department

UNION ALL

SELECT "Grand Total", SUM(salary) 
FROM employees;

/* Display employees working in Beirut and employees working in Beqaa using the UNION
operator.*/
SELECT emp_name, city
FROM employees
WHERE city = "Beirut"

UNION

SELECT emp_name, city
FROM employees
WHERE city = "Beqaa";


/* Using a SELF JOIN, display employee names along with their respective manager names.*/

SELECT e.emp_name AS Employee,
       m.emp_name AS Manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id;


/*Display the names of employees whose salary is greater than the average salary of all
employees.*/
  SELECT emp_name ,salary FROM employees
  WHERE salary >(SELECT AVG(salary) FROM employees);
  
  
 /*Create a VIEW named IT_Employees that displays the employee name, department, and salary of
employees working in the IT department.*/
CREATE VIEW IT_Employees AS SELECT emp_name, department, salary FROM employees
WHERE department = "IT";


/*Write an SQL query to display all records from the IT_Employees view.*/
SELECT * FROM it_employees ;



/* Create a stored procedure named GetAllEmployees that displays all records from the Employee
table.
(Procedure without parameters)*/
DELIMITER $$

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM employees;
END $$

DELIMITER ;
       /* call procedure */
       CALL GetAllEmployees();



/*Create a stored procedure named GetEmployeesByDepartment that accepts a department
name as input and displays employees belonging to that department.
(Procedure with one input parameter)*/
DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_name VARCHAR(50))
BEGIN
    SELECT *
    FROM employees
    WHERE department = dept_name;
END $$

DELIMITER ;

    /* call procedure */
    CALL GetEmployeesByDepartment("HR");




/*
Create a stored procedure named GetEmployeesBySalary that accepts a salary amount as input
and displays employees whose salary is greater than the given value.
(Procedure with one input parameter)*/
DELIMITER $$

CREATE PROCEDURE GetEmployeesBySalary(IN min_salary INT)
BEGIN
    SELECT *
    FROM employees
    WHERE salary > min_salary;
END $$

DELIMITER ;

    /* call procedure */
    CALL GetEmployeesBySalary(60000);
