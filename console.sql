CREATE TABLE Department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department_id INT,
    salary NUMERIC(10,2),
    CONSTRAINT fk_employee_department 
        FOREIGN KEY (department_id) REFERENCES Department(id)
        ON DELETE SET NULL
);
-- 1
-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
SELECT e.id AS employee_id, e.full_name, d.name AS department_name
FROM Employee e
INNER JOIN Department d ON e.department_id = d.id;

-- 2
-- Tính lương trung bình của từng phòng ban, hiển thị: department_name, avg_salary
SELECT d.name AS department_name, AVG(e.salary) AS avg_salary
FROM Employee e
INNER JOIN Department d ON e.department_id = d.id
GROUP BY d.id, d.name;

-- 3
-- Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
SELECT d.name AS department_name, AVG(e.salary) AS avg_salary
FROM Employee e
INNER JOIN Department d ON e.department_id = d.id
GROUP BY d.id, d.name
HAVING AVG(e.salary) > 10000000.00;

-- 4
-- Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
SELECT d.id AS department_id, d.name AS department_name
FROM Department d
LEFT JOIN Employee e ON d.id = e.department_id
WHERE e.id IS NULL;
