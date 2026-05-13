CREATE DATABASE company;

USE company;

CREATE TABLE employees (
      id INT AUTO_INCREMENT PRIMARY KEY,
      name VARCHAR(50) NOT NULL,
      department VARCHAR(50) NOT NULL,
      salary DECIMAL(10,2) NOT NULL
);
DELIMITER // 
create trigger update_department 
before insert ON employees for each row 
Begin 
IF NEW.salary >=5000 then 
SET  NEW.department = 'Mannagement' ;
ELSEIF NEW .salary >= 3000 then 
SET NEW.department = 'Sale' ;
ELSE 
SET NEW.department = 'Support';
END IF;
END // 
DELIMITER ; 
INSERT INTO employees (name, department, salary)
VALUES      ('John Doe', 'A', 3500),
                    ('Jane Smith', 'A', 2000),
                    ('David Johnson', 'A', 6000);
                    select * from employees ;
                    
			
