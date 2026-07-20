--liquibase formatted sql


--changeset rahil:004

CREATE TABLE employee_salary
(
    salary_id INT PRIMARY KEY,
    emp_id INT,
    salary_date DATE,
    salary_amount NUMERIC(10,2)
);


--rollback DROP TABLE employee_salary;
