CREATE DATABASE session09_hackathon;
USE session09_hackathon;
-- phần 1: 
-- 1. tạo bảng 
-- bảng phòng ban
CREATE TABLE Department (
	department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(225) NOT NULL
);
-- bảng nhân viên
CREATE TABLE Employee (
	employee_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id VARCHAR(10) NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);
-- bảng dự án 
CREATE TABLE Project (
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    budget DECIMAL(15,2) NOT NULL,
    status VARCHAR(50) CHECK (status = 'Active' OR status = 'Completed' OR status = 'Pending')
);
-- bảng phân công dự án 
CREATE TABLE Assignment (	
	assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id VARCHAR(50) NOT NULL,
    project_id INT NOT NULL,
    role VARCHAR(50) NOT NULL,
    bonus_amount DECIMAL(10,2),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (project_id) REFERENCES Project(project_id)
);
-- 2. thêm dữ liệu 
INSERT INTO Department (department_id, department_name, location)
VALUES 
('D001', 'Information Technology', 'Floor 4, Building A'),
('D002', 'Human Resources', 'Floor 2, Building B'),
('D003', 'Finance & Accounting', 'Floor 3, Building A'),
('D004', 'Marketing & Sales', 'Floor 5, Building C'),
('D005', 'Research & Development', 'Floor 6, Building D');

INSERT INTO Employee (employee_id, full_name, email, phone_number, hire_date, department_id) 
VALUES 
('E001', 'Nguyen Minh Anh', 'anh.nm@company.com', '0912345678', '2022-01-15', 'D001'),
('E002', 'Tran Thi Thanh', 'thanh.tt@company.com', '0923456789', '2021-05-20', 'D002'),
('E003', 'Pham Hoang Nam', 'nam.ph@company.com', '0934567890', '2023-03-10', 'D001'),
('E004', 'Le Thu Thao', 'thao.lt@company.com', '0945678901', '2020-11-25', 'D003'),
('E005', 'Vu Duc Cuong', 'cuong.vd@company.com', '0956789012', '2024-02-01', 'D005');

INSERT INTO Project (project_id, project_name, budget, status )
VALUES 
(1, 'ERP System Upgrade', 500000, 'Active' ),
(2, 'Mobile App Launch', 250000, 'Pending' ),
(3, 'Annual Financial Audit', 100000, 'Completed' ),
(4, 'Market Expansion Asia', 800000, 'Active' ),
(5, 'AI Research Pilot', 150000, 'Pending' );

INSERT INTO Assignment (assignment_id, employee_id, project_id, role, bonus_amount)
VALUES 
(1, 'E001', 1, 'Manager', 2000),
(2, 'E003', 1, 'Developer', 1700),
(3, 'E002', 4, 'Developer', 1500),
(4, 'E004', 3, 'Tester', 1300),
(5, 'E001', 5, 'Tester', 1000);
-- 3. 
UPDATE Department
SET location = 'Landmark Tower, HCM City'
WHERE department_id = 'D003';
-- 4.
UPDATE Project
SET budget = budget + budget * 0.2, status = 'Active'
WHERE project_id = 1;
-- 5
DELETE 
FROM Assignment 
WHERE bonus_amount < 1200 AND project_id IN (SELECT project_id
									FROM Project
									WHERE status = 'Active');
-- 6.
SELECT project_id, project_name 
FROM Project
WHERE budget > 300000 AND project_id IN (SELECT project_id
									FROM Project
									WHERE status = 'Active');
-- 7. 
SELECT full_name, email, phone_number
FROM Employee
WHERE full_name LIKE ('%Anh%');
-- 8.
SELECT employee_id, full_name, hire_date
FROM Employee 
ORDER BY hire_date DESC;
-- 9
SELECT employee_id, full_name, hire_date
FROM Employee 
ORDER BY hire_date ASC 
LIMIT 3;
-- 10 
SELECT employee_id, full_name
FROM Employee 
ORDER BY hire_date ASC 
LIMIT 2
OFFSET 4;
-- 11
SELECT e.employee_id, e.full_name, d.department_name
FROM Employee e
INNER JOIN Department d
ON e.department_id = d.department_id;
-- 12
SELECT *
FROM Department d
LEFT JOIN Employee e
ON e.department_id = d.department_id;
-- 13
SELECT status, SUM(budget) AS 'Tong thanh vien'
FROM Project
GROUP BY status;
-- 15
SELECT project_id, project_name, budget
FROM Project
WHERE budget >  (SELECT AVG(budget)
					FROM Project);
-- 16 
SELECT e.full_name, e.email
FROM Employee e
JOIN Assignment a
ON e.employee_id = a.employee_id
JOIN Project p
ON p.project_id = a.project_id
WHERE p.project_name = 'ERP System Upgrade';
-- 17
SELECT e.full_name, d.department_name, p.project_name, a.role, a.bonus_amount
FROM Employee e
JOIN Department d
ON e.department_id = d.department_id
JOIN Assignment a
ON e.employee_id = a.employee_id
JOIN Project p
ON p.project_id = a.project_id;
-- 14
-- hiển thị nhân viên tham gia 2 dự án 
SELECT e.employee_id, COUNT(project_id) AS count_Project
FROM Employee e
JOIN Assignment a
ON e.employee_id = a.employee_id
JOIN Project p
ON p.project_id = a.project_id
GROUP BY e.employee_id
HAVING 