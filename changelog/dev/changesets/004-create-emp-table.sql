--liquibase formatted sql

--changeset rahil:004

CREATE TABLE emp
(
    empno INT,
    fname VARCHAR(25),
    job VARCHAR(25),
    sal NUMERIC(7,3),
    deptno INT
);

--rollback DROP TABLE emp;
