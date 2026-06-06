-- Consulta de indices
SELECT index_name, table_name, uniqueness, status 
FROM user_indexes 
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS')
ORDER BY table_name;

-- desactivar restricciones de las tablas 
ALTER TABLE departments DISABLE CONSTRAINT dept_id_pk CASCADE;
ALTER TABLE employees DISABLE CONSTRAINT emp_emp_id_pk CASCADE;
ALTER TABLE employees DISABLE CONSTRAINT emp_dept_fk;

-- insertar valores errados 
INSERT INTO departments (department_id, department_name, manager_id, location_id) 
VALUES (10, 'Departamento de Prueba Erroneo', NULL, NULL);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary) 
VALUES (100, 'Nombre', 'Invalido', 'correo_repetido@mail.com', TO_DATE('2025-12-25', 'YYYY-MM-DD'), 'IT_PROG', 3000);
COMMIT;

--Intento iomitir los indices no usados, nome funciona 
ALTER TABLE departments DISABLE CONSTRAINT dept_id_pk CASCADE;
ALTER TABLE employees DISABLE CONSTRAINT emp_emp_id_pk CASCADE;

ALTER INDEX dept_id_pk UNUSABLE;
ALTER INDEX emp_emp_id_pk UNUSABLE;

ALTER SESSION SET SKIP_UNUSABLE_INDEXES = TRUE;

INSERT INTO departments (department_id, department_name, manager_id, location_id) 
VALUES (10, 'Dept Dup', NULL, NULL);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary) 
VALUES (100, 'Chanito', 'Dup', 'chan_dup@mail.com', SYSDATE, 'IT_PROG', 4000);

COMMIT;

-- creamos la tabla deparments2 e ingresamos 3 datos 
CREATE TABLE departments2 AS 
SELECT * FROM departments;

INSERT INTO departments2 (department_id, department_name, manager_id, location_id)
VALUES (900, 'Modelado de Datos', 100, 1000);

INSERT INTO departments2 (department_id, department_name, manager_id, location_id)
VALUES (901, 'Desarrollo Web HTML', 101, 1100);

INSERT INTO departments2 (department_id, department_name, manager_id, location_id)
VALUES (902, 'Sistemas Oracle 21c', 102, 1200);

-- consulta sobre la segunda tabla 
SELECT * FROM departments2;

-- bloque begin y end
BEGIN
    UPDATE departments2 
    SET department_name = 'Inteligencia Artificial' 
    WHERE department_id = 900;
    
    COMMIT;
END;