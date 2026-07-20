--liquibase formatted sql


--changeset rahil:008


CREATE INDEX idx_emp_name
ON emp(emp_name);


--rollback DROP INDEX idx_emp_name;
