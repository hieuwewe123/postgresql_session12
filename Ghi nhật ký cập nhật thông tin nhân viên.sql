CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    position VARCHAR(50)
);

CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(50),
    action_time TIMESTAMP
);

INSERT INTO employees (name, position) VALUES
('Nguyễn Văn An', 'Nhân viên kinh doanh'),
('Trần Thị Lan', 'Kế toán'),
('Lê Minh Tuấn', 'Developer');

CREATE OR REPLACE FUNCTION log_employee_update()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO employee_log (emp_name, action_time)
    VALUES (NEW.name, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_employee_update
    AFTER UPDATE ON employees
    FOR EACH ROW
    WHEN (OLD.* IS DISTINCT FROM NEW.*)
    EXECUTE FUNCTION log_employee_update();

UPDATE employees SET position = 'Senior Developer' WHERE name = 'Lê Minh Tuấn';
UPDATE employees SET name = 'Nguyễn Thị Hồng An' WHERE emp_id = 1;
UPDATE employees SET position = 'Trưởng phòng kế toán' WHERE name = 'Trần Thị Lan';

SELECT * FROM employee_log;