
DELIMITER //

CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.email NOT LIKE '%@company.com' THEN
        SET NEW.email = CONCAT(NEW.email, '@company.com');
    END IF;
END //

DELIMITER ;



DELIMITER //

CREATE TRIGGER after_employee_insert
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salaries (employee_id, base_salary, bonus)
    VALUES (NEW.employee_id, 10000.00, 0.00);
END //

DELIMITER ;




DELIMITER //

CREATE TRIGGER before_attendance_update
BEFORE UPDATE ON attendance
FOR EACH ROW
BEGIN
    IF NEW.check_out_time IS NOT NULL AND (OLD.check_out_time IS NULL OR NEW.check_out_time != OLD.check_out_time) THEN
        SET NEW.total_hours = ROUND(TIMESTAMPDIFF(MINUTE, NEW.check_in_time, NEW.check_out_time) / 60, 2);
    END IF;
END //

DELIMITER ;
