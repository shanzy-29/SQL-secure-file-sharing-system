
--CREATE DATABASE SecureFileSharingDB;
USE SecureFileSharingDB;

-- Table 1: Department
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Department')
BEGIN
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) UNIQUE NOT NULL
);
END
-- Table 2: FileType
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'FileType')
BEGIN
CREATE TABLE FileType (
    TypeID INT PRIMARY KEY,
    TypeName VARCHAR(50) UNIQUE NOT NULL
);
END
-- Table 3: Employee
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Employee')
BEGIN
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Role VARCHAR(20) DEFAULT 'Employee',
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
END
-- Table 4: Files
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Files')
BEGIN
CREATE TABLE Files (
    FileID INT PRIMARY KEY,
    FileName VARCHAR(100) NOT NULL,
   UploadedBy INT,
    TypeID INT,
    DeptID INT,
    FOREIGN KEY (UploadedBy) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (TypeID) REFERENCES FileType(TypeID),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
END
-- Table 5: AccessLog
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AccessLog')
BEGIN
CREATE TABLE AccessLog (
LogID int primary key,
    FileID INT,
    EmployeeID INT,
    AccessTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(10) CHECK (Status IN ('Granted', 'Denied')),
   
    FOREIGN KEY (FileID) REFERENCES Files(FileID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);
END
-- Table 6: ShareLink
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ShareLink')
BEGIN
CREATE TABLE ShareLink (
    LinkID INT primary key,
    FileID INT,
    CreatedBy INT,
    ExpiryDate DATETIME NOT NULL,

    FOREIGN KEY (FileID) REFERENCES Files(FileID),
    FOREIGN KEY (CreatedBy) REFERENCES Employee(EmployeeID)
);
END

-- ============================================
-- INSERT DATA (10+ rows per table)
-- ============================================

-- Department (10 rows)
--INSERT INTO Department VALUES (1, 'IT');
--INSERT INTO Department VALUES (2, 'HR');
--INSERT INTO Department VALUES (3, 'Sales');
--INSERT INTO Department VALUES (4, 'Finance');
--INSERT INTO Department VALUES (5, 'Marketing');
--INSERT INTO Department VALUES (6, 'Operations');
--INSERT INTO Department VALUES (7, 'Legal');
--INSERT INTO Department VALUES (8, 'R&D');
--INSERT INTO Department VALUES (9, 'Customer Support');
--INSERT INTO Department VALUES (10, 'Administration');

-- FileType (10 rows)
--INSERT INTO FileType VALUES (1, 'Document');
--INSERT INTO FileType VALUES (2, 'Spreadsheet');
--INSERT INTO FileType VALUES (3, 'PDF');
--INSERT INTO FileType VALUES (4, 'Image');
--INSERT INTO FileType VALUES (5, 'Code');
--INSERT INTO FileType VALUES (6, 'Video');
--INSERT INTO FileType VALUES (7, 'Audio');
--INSERT INTO FileType VALUES (8, 'Presentation');
--INSERT INTO FileType VALUES (9, 'Archive');
--INSERT INTO FileType VALUES (10, 'Database');

-- Employee (10 rows)
--INSERT INTO Employee VALUES (1, 'Ali', 'ali@company.com', 'Admin', 1);
--INSERT INTO Employee VALUES (2, 'Sara', 'sara@company.com', 'Manager', 1);
--INSERT INTO Employee VALUES (3, 'Zain', 'zain@company.com', 'Employee', 2);
--INSERT INTO Employee VALUES (4, 'Hira', 'hira@company.com', 'Employee', 2);
--INSERT INTO Employee VALUES (5, 'Omar', 'omar@company.com', 'Manager', 3);
--INSERT INTO Employee VALUES (6, 'Fatima', 'fatima@company.com', 'Employee', 3);
--INSERT INTO Employee VALUES (7, 'Ahmed', 'ahmed@company.com', 'Employee', 4);
--INSERT INTO Employee VALUES (8, 'Ayesha', 'ayesha@company.com', 'Employee', 5);
--INSERT INTO Employee VALUES (9, 'Bilal', 'bilal@company.com', 'Manager', 6);
--INSERT INTO Employee VALUES (10, 'Nadia', 'nadia@company.com', 'Employee', 7);

-- Files (10 rows)
--INSERT INTO Files VALUES (101, 'Report.docx', 'Document', 2, 1, 1);
--INSERT INTO Files VALUES (102, 'Budget.xlsx', 'Spreadsheet', 5, 2, 4);
--INSERT INTO Files VALUES (103, 'Guidelines.pdf', 'PDF', 1, 3, 2);
--INSERT INTO Files VALUES (104, 'Logo.png', 'Image', 2, 4, 1);
--INSERT INTO Files VALUES (105, 'app.py', 'Code', 3, 5, 1);
--INSERT INTO Files VALUES (106, 'Salaries.xlsx', 'Spreadsheet', 4, 2, 2);
--INSERT INTO Files VALUES (107, 'Policy.pdf', 'PDF', 1, 3, 2);
--INSERT INTO Files VALUES (108, 'SalesReport.xlsx', 'Spreadsheet', 5, 2, 3);
--INSERT INTO Files VALUES (109, 'Tutorial.mp4', 'Video', 8, 6, 5);
--INSERT INTO Files VALUES (110, 'Backup.zip', 'Archive', 9, 9, 6);

-- AccessLog (20 rows)
--INSERT INTO AccessLog VALUES (1, 101, 3, '2026-06-01 09:30:00', 'Granted');
--INSERT INTO AccessLog VALUES (2, 101, 4, '2026-06-01 10:15:00', 'Granted');
--INSERT INTO AccessLog VALUES (3, 102, 2, '2026-06-01 11:45:00', 'Granted');
--INSERT INTO AccessLog VALUES (4, 103, 4, '2026-06-02 09:30:00', 'Denied');
--INSERT INTO AccessLog VALUES (5, 103, 1, '2026-06-02 09:35:00', 'Granted');
--INSERT INTO AccessLog VALUES (6, 104, 5, '2026-06-02 14:30:00', 'Granted');
--INSERT INTO AccessLog VALUES (7, 101, 5, '2026-06-03 09:00:00', 'Granted');
--INSERT INTO AccessLog VALUES (8, 102, 3, '2026-06-03 10:30:00', 'Denied');
--INSERT INTO AccessLog VALUES (9, 105, 4, '2026-06-03 14:00:00', 'Granted');
--INSERT INTO AccessLog VALUES (10, 105, 2, '2026-06-04 09:15:00', 'Granted');
--INSERT INTO AccessLog VALUES (11, 106, 4, '2026-06-04 11:00:00', 'Granted');
--INSERT INTO AccessLog VALUES (12, 106, 3, '2026-06-04 11:30:00', 'Granted');
--INSERT INTO AccessLog VALUES (13, 107, 3, '2026-06-05 09:00:00', 'Denied');
--INSERT INTO AccessLog VALUES (14, 107, 4, '2026-06-05 09:45:00', 'Granted');
--INSERT INTO AccessLog VALUES (15, 108, 6, '2026-06-05 14:30:00', 'Granted');
--INSERT INTO AccessLog VALUES (16, 109, 8, '2026-06-06 10:30:00', 'Granted');
--INSERT INTO AccessLog VALUES (17, 110, 9, '2026-06-06 16:00:00', 'Granted');
--INSERT INTO AccessLog VALUES (18, 101, 7, '2026-06-07 08:00:00', 'Denied');
--INSERT INTO AccessLog VALUES (19, 103, 10, '2026-06-07 09:00:00', 'Denied');
--INSERT INTO AccessLog VALUES (20, 108, 3, '2026-06-07 11:00:00', 'Granted');

-- ShareLink (10 rows)
--INSERT INTO ShareLink VALUES (1, 101, 2, '2026-06-15 23:59:59');
--INSERT INTO ShareLink VALUES (2, 103, 1, '2026-06-10 23:59:59');
--INSERT INTO ShareLink VALUES (3, 105, 3, '2026-06-20 23:59:59');
--INSERT INTO ShareLink VALUES (4, 108, 5, '2026-06-18 23:59:59');
--INSERT INTO ShareLink VALUES (5, 102, 5, '2026-06-12 23:59:59');
--INSERT INTO ShareLink VALUES (6, 104, 2, '2026-06-25 23:59:59');
--INSERT INTO ShareLink VALUES (7, 106, 4, '2026-06-14 23:59:59');
--INSERT INTO ShareLink VALUES (8, 107, 1, '2026-06-09 23:59:59');
--INSERT INTO ShareLink VALUES (9, 109, 8, '2026-06-30 23:59:59');
--INSERT INTO ShareLink VALUES (10, 110, 9, '2026-06-28 23:59:59');


-- ============================================
-- ALL SQL COMMANDS (Updated for 6 Tables)
-- ============================================

-- Basic SELECT from all tables
SELECT * FROM Employee;
SELECT * FROM Department;
SELECT * FROM FileType;
SELECT * FROM Files;
SELECT * FROM AccessLog;
SELECT * FROM ShareLink;


-- UPDATE commands
UPDATE Employee SET Role = 'Admin' WHERE EmployeeID = 1;
UPDATE Department SET DeptName = 'Information Technology' WHERE DeptID = 1;
UPDATE FileType SET TypeName = 'Excel' WHERE TypeID = 2;

-- DELETE commands
DELETE FROM AccessLog WHERE LogID = 1;
DELETE FROM ShareLink WHERE LinkID = 5;

-- ORDER BY ASC
SELECT * FROM Employee ORDER BY Name ASC;
SELECT * FROM Files ORDER BY FileName ASC;

-- ORDER BY DESC
SELECT * FROM AccessLog ORDER BY AccessTime DESC;
SELECT * FROM ShareLink ORDER BY ExpiryDate DESC;

-- DISTINCT
SELECT DISTINCT Role FROM Employee;
SELECT DISTINCT Status FROM AccessLog;


-- GROUP BY with COUNT
SELECT Status, COUNT(*) FROM AccessLog GROUP BY Status;
SELECT DeptID, COUNT(*) FROM Employee GROUP BY DeptID;


-- ALTER TABLE commands
--ALTER TABLE Employee ADD Phone VARCHAR(15);
--ALTER TABLE Employee DROP COLUMN Phone;
--ALTER TABLE Files ADD UploadDate DATETIME DEFAULT GETDATE();
--ALTER TABLE Files DROP COLUMN FileType;

-- WHERE clause
SELECT * FROM AccessLog WHERE Status = 'Granted';
SELECT * FROM Files WHERE FileID = 2;
SELECT * FROM Employee WHERE DeptID = 2;

-- LIKE operator
SELECT * FROM Employee WHERE Name LIKE 'A%';
SELECT * FROM Files WHERE FileName LIKE '%Report%';

-- AND operator
SELECT * FROM AccessLog WHERE Status = 'Granted' AND FileID = 101;
SELECT * FROM Employee WHERE Role = 'Manager' AND DeptID = 1;

-- OR operator
SELECT * FROM Employee WHERE Role = 'Admin' OR Role = 'Manager';
SELECT * FROM Files WHERE FileID = 3 OR TypeID = 4;

-- BETWEEN operator
SELECT * FROM AccessLog WHERE LogID BETWEEN 3 AND 7;
SELECT * FROM ShareLink WHERE LinkID BETWEEN 2 AND 8;

-- IN operator
SELECT * FROM Employee WHERE Role IN ('Admin', 'Manager');
SELECT * FROM Files WHERE FileID IN (101, 103, 105);

-- NOT operator
SELECT * FROM AccessLog WHERE NOT Status = 'Denied';
SELECT * FROM Employee WHERE NOT DeptID = 1;

-- MIN aggregate
SELECT MIN(AccessTime) FROM AccessLog;
SELECT MIN(ExpiryDate) FROM ShareLink;

-- MAX aggregate
SELECT MAX(AccessTime) FROM AccessLog;
SELECT MAX(ExpiryDate) FROM ShareLink;

-- COUNT aggregate
SELECT COUNT(*) FROM AccessLog WHERE Status = 'Granted';
SELECT COUNT(*) FROM Files WHERE DeptID = 1;

-- AVG aggregate
SELECT AVG(LogID) FROM AccessLog;
SELECT AVG(FileID) FROM Files;

-- SUM aggregate
SELECT SUM(FileID) FROM Files;
SELECT SUM(LogID) FROM AccessLog;

--inner join
SELECT Employee.Name, Department.DeptName
FROM Employee
INNER JOIN Department 
ON Employee.DeptID = Department.DeptID;

--left join
SELECT Employee.Name, AccessLog.Status
FROM Employee
LEFT JOIN AccessLog
ON Employee.EmployeeID = AccessLog.EmployeeID;

--right join
SELECT AccessLog.LogID, Employee.Name
FROM AccessLog
RIGHT JOIN Employee ON AccessLog.EmployeeID = Employee.EmployeeID;

--full outer
SELECT Employee.Name, AccessLog.LogID
FROM Employee
LEFT JOIN AccessLog ON Employee.EmployeeID = AccessLog.EmployeeID
UNION
SELECT Employee.Name, AccessLog.LogID
FROM Employee
RIGHT JOIN AccessLog ON Employee.EmployeeID = AccessLog.EmployeeID;


--AS
SELECT Employee.Name AS EmpName, Department.DeptName AS Dept
FROM Employee
INNER JOIN Department ON Employee.DeptID = Department.DeptID;