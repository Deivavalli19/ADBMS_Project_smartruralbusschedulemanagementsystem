-- ============================================================================
-- SMART RURAL BUS SCHEDULE MANAGEMENT SYSTEM (SRBSMS)
-- Database: SRBSMS_DB
-- ============================================================================

DROP DATABASE IF EXISTS SRBSMS_DB;
CREATE DATABASE srbsms1;
USE srbsms1;

-- ============================================================================
-- 1. DDL: TABLE DEFINITIONS WITH CONSTRAINTS
-- ============================================================================

CREATE TABLE District (
    District_ID INT PRIMARY KEY,
    District_Name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Village (
    Village_ID INT PRIMARY KEY,
    Village_Name VARCHAR(100) NOT NULL,
    District_ID INT NOT NULL,
    FOREIGN KEY (District_ID) REFERENCES District(District_ID) ON DELETE CASCADE
);

CREATE TABLE Bus (
    Bus_ID INT PRIMARY KEY,
    Bus_Number VARCHAR(20) NOT NULL UNIQUE,
    Bus_Name VARCHAR(50) NOT NULL,
    Bus_Status VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT chk_bus_status CHECK (Bus_Status IN ('Active', 'Inactive'))
);

CREATE TABLE Route (
    Route_ID INT PRIMARY KEY,
    Source VARCHAR(50) NOT NULL,
    Destination VARCHAR(50) NOT NULL,
    Distance DECIMAL(6,2) NOT NULL,
    CONSTRAINT chk_route_distance CHECK (Distance > 0)
);

CREATE TABLE Driver (
    Driver_ID INT PRIMARY KEY,
    Driver_Name VARCHAR(50) NOT NULL,
    Age INT,
    Phone_Number VARCHAR(15),
    Salary DECIMAL(10,2),
    Bus_ID INT,
    CONSTRAINT chk_driver_age CHECK (Age IS NULL OR Age BETWEEN 18 AND 65),
    CONSTRAINT chk_driver_salary CHECK (Salary >= 0),
    FOREIGN KEY (Bus_ID) REFERENCES Bus(Bus_ID) ON DELETE SET NULL
);

CREATE TABLE Conductor (
    Conductor_ID INT PRIMARY KEY,
    Conductor_Name VARCHAR(50) NOT NULL,
    Age INT,
    Phone_Number VARCHAR(15),
    Salary DECIMAL(10,2),
    Bus_ID INT,
    CONSTRAINT chk_conductor_salary CHECK (Salary >= 0),
    FOREIGN KEY (Bus_ID) REFERENCES Bus(Bus_ID) ON DELETE SET NULL
);

CREATE TABLE Schedule (
    Schedule_ID INT PRIMARY KEY,
    Bus_ID INT NOT NULL,
    Route_ID INT NOT NULL,
    Departure_Time TIME NOT NULL,
    Arrival_Time TIME NOT NULL,
    FOREIGN KEY (Bus_ID) REFERENCES Bus(Bus_ID) ON DELETE CASCADE,
    FOREIGN KEY (Route_ID) REFERENCES Route(Route_ID) ON DELETE CASCADE
);

CREATE TABLE `User` (
    User_ID INT PRIMARY KEY,
    User_Name VARCHAR(50) NOT NULL UNIQUE,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(100) NOT NULL,
    Role VARCHAR(20) NOT NULL DEFAULT 'User',
    CONSTRAINT chk_user_role CHECK (Role IN ('Admin', 'User'))
);

-- ============================================================================
-- 2. DML: DATA POPULATION
-- ============================================================================

INSERT INTO District (District_ID, District_Name) VALUES
(1, 'Dharmapuri'), (2, 'Salem'), (3, 'Coimbatore'), (4, 'Erode'),
(5, 'Namakkal'), (6, 'Krishnagiri'), (7, 'Tiruppur'), (8, 'Karur'),
(9, 'Vellore'), (10, 'Madurai'), (11, 'Tirunelveli'), (12, 'Thanjavur');

INSERT INTO Village (Village_ID, Village_Name, District_ID) VALUES
(1, 'Pennagaram', 1), (2, 'Palacode', 1), (3, 'Harur', 1),
(4, 'Mettur', 2), (5, 'Attur', 2), (6, 'Pollachi', 3),
(7, 'Bhavani', 4), (8, 'Rasipuram', 5), (9, 'Hosur', 6),
(10, 'Dharapuram', 7), (11, 'Ambasamudram', 11), (12, 'Kumbakonam', 12);

INSERT INTO Bus (Bus_ID, Bus_Number, Bus_Name, Bus_Status) VALUES
(1, 'TN29A1001', 'Dharmapuri Express', 'Active'),
(2, 'TN29A1002', 'Village Express', 'Active'),
(3, 'TN30B2001', 'Salem Rural', 'Active'),
(4, 'TN38C3001', 'Coimbatore Rural', 'Active'),
(5, 'TN33D4001', 'Erode Express', 'Active'),
(6, 'TN34E5001', 'Namakkal Rural', 'Active'),
(7, 'TN36F6001', 'Krishnagiri Express', 'Active'),
(8, 'TN39G7001', 'Tiruppur Rural', 'Active'),
(9, 'TN47H8001', 'Karur Express', 'Active'),
(10, 'TN58J9001', 'Madurai Rural', 'Inactive'),
(11, 'TN72K1101', 'Nellai Rural', 'Active'),
(12, 'TN49L1201', 'Chola Express', 'Active');

INSERT INTO Driver (Driver_ID, Driver_Name, Age, Phone_Number, Salary, Bus_ID) VALUES
(1, 'Ramesh', 40, '9876543210', 25000.00, 1),
(2, 'Suresh', 42, '9876543211', 26000.00, 2),
(3, 'Kumar', 38, '9876543212', 25000.00, 3),
(4, 'Mani', 45, '9876543213', 27000.00, 4),
(5, 'Arun', 39, NULL, 25500.00, 5), -- Deliberate NULL for Data Cleaning Demo
(6, 'Vijay', 41, '9876543215', 26500.00, 6),
(7, 'Dinesh', 37, '9876543216', 24500.00, 7),
(8, 'Prakash', 44, '9876543217', 27500.00, 8),
(9, 'Sathish', 40, '9876543218', 26000.00, 9),
(10, 'Ganesh', 43, '9876543219', 27000.00, 10),
(11, 'Murugan', 42, '9876543220', 26500.00, 11),
(12, 'Velu', 39, '9876543221', 25500.00, 12);

INSERT INTO Conductor (Conductor_ID, Conductor_Name, Age, Phone_Number, Salary, Bus_ID) VALUES
(1, 'Bala', 35, '9876500011', 18000.00, 1),
(2, 'Selvam', 36, '9876500012', 18500.00, 2),
(3, 'Mohan', 34, '9876500013', 18000.00, 3),
(4, 'Ravi', 37, '9876500014', 19000.00, 4),
(5, 'Gopi', 33, '9876500015', 18000.00, 5),
(6, 'Vijay', 38, '9876500016', 19500.00, 6),
(7, 'Dinesh', 32, '9876500017', 17500.00, 7),
(8, 'Prakash', 40, '9876500018', 20000.00, 8),
(9, 'Sathish', 35, '9876500019', 18500.00, 9),
(10, 'Ganesh', 39, '9876500020', 19500.00, 10),
(11, 'Saravanan', 36, '9876500021', 19000.00, 11),
(12, 'Kannan', 34, '9876500022', 18500.00, 12);

INSERT INTO Route (Route_ID, Source, Destination, Distance) VALUES
-- Original 12 Forward Routes
(1,  'Pennagaram',  'Palacode',     25.50),
(2,  'Palacode',    'Harur',        30.00),
(3,  'Harur',       'Mettur',       45.00),
(4,  'Mettur',      'Attur',        35.50),
(5,  'Attur',       'Pollachi',     50.00),
(6,  'Pollachi',    'Bhavani',      40.00),
(7,  'Bhavani',     'Rasipuram',    55.50),
(8,  'Rasipuram',   'Hosur',        60.00),
(9,  'Hosur',       'Dharapuram',   70.00),
(10, 'Dharapuram',  'Pennagaram',   80.00),
(11, 'Pennagaram',  'Dharmapuri',   32.00),
(12, 'Dharmapuri',  'Salem',        65.00),

-- 12 Reverse Return Routes (Return Trips)
(13, 'Palacode',    'Pennagaram',   25.50),
(14, 'Harur',       'Palacode',     30.00),
(15, 'Mettur',      'Harur',        45.00),
(16, 'Attur',       'Mettur',       35.50),
(17, 'Pollachi',    'Attur',        50.00),
(18, 'Bhavani',     'Pollachi',     40.00),
(19, 'Rasipuram',   'Bhavani',      55.50),
(20, 'Hosur',       'Rasipuram',    60.00),
(21, 'Dharapuram',  'Hosur',        70.00),
(22, 'Pennagaram',  'Dharapuram',   80.00),
(23, 'Dharmapuri',  'Pennagaram',   32.00),
(24, 'Salem',       'Dharmapuri',   65.00),

-- 8 High-Demand Cross-Connections
(25, 'Salem',       'Attur',        52.00),
(26, 'Attur',       'Salem',        52.00),
(27, 'Salem',       'Mettur',       48.00),
(28, 'Mettur',      'Salem',        48.00),
(29, 'Dharmapuri',  'Harur',        38.00),
(30, 'Harur',       'Dharmapuri',   38.00),
(31, 'Hosur',       'Pennagaram',   78.00),
(32, 'Pennagaram',  'Hosur',        78.00)
ON DUPLICATE KEY UPDATE 
    Source = VALUES(Source), 
    Destination = VALUES(Destination), 
    Distance = VALUES(Distance);
    

INSERT INTO Schedule (Schedule_ID, Bus_ID, Route_ID, Departure_Time, Arrival_Time) VALUES
-- Route 1 & 13 (Pennagaram <-> Palacode)
(1,  1, 1,  '06:00:00', '06:45:00'),
(2,  1, 13, '07:15:00', '08:00:00'),
(3,  2, 1,  '09:00:00', '09:45:00'),
(4,  2, 13, '10:15:00', '11:00:00'),

-- Route 2 & 14 (Palacode <-> Harur)
(5,  2, 2,  '06:30:00', '07:20:00'),
(6,  2, 14, '07:45:00', '08:35:00'),
(7,  3, 2,  '11:30:00', '12:20:00'),
(8,  3, 14, '13:00:00', '13:50:00'),

-- Route 3 & 15 (Harur <-> Mettur)
(9,  3, 3,  '07:00:00', '08:00:00'),
(10, 3, 15, '08:30:00', '09:30:00'),
(11, 4, 3,  '14:00:00', '15:00:00'),
(12, 4, 15, '15:30:00', '16:30:00'),


-- Route 4 & 16 (Mettur <-> Attur)
(13, 4, 4,  '06:15:00', '07:10:00'),
(14, 4, 16, '07:30:00', '08:25:00'),
(15, 5, 4,  '12:45:00', '13:40:00'),
(16, 5, 16, '14:00:00', '14:55:00'),

-- Route 5 & 17 (Attur <-> Pollachi)
(17, 5, 5,  '05:45:00', '07:00:00'),
(18, 5, 17, '07:30:00', '08:45:00'),
(19, 6, 5,  '13:00:00', '14:15:00'),
(20, 6, 17, '14:45:00', '16:00:00'),

-- Route 6 & 18 (Pollachi <-> Bhavani)
(21, 6, 6,  '06:00:00', '07:05:00'),
(22, 6, 18, '07:30:00', '08:35:00'),
(23, 7, 6,  '12:30:00', '13:35:00'),
(24, 7, 18, '14:00:00', '15:05:00'),

-- Route 7 & 19 (Bhavani <-> Rasipuram)
(25, 7, 7,  '06:30:00', '07:45:00'),
(26, 7, 19, '08:15:00', '09:30:00'),
(27, 8, 7,  '13:15:00', '14:30:00'),
(28, 8, 19, '15:00:00', '16:15:00'),

-- Route 8 & 20 (Rasipuram <-> Hosur)
(29, 8, 8,  '05:30:00', '07:00:00'),
(30, 8, 20, '07:30:00', '09:00:00'),
(31, 9, 8,  '12:30:00', '14:00:00'),
(32, 9, 20, '14:30:00', '16:00:00'),

-- Route 9 & 21 (Hosur <-> Dharapuram)
(33, 9,  9,  '06:00:00', '07:45:00'),
(34, 9,  21, '08:15:00', '10:00:00'),
(35, 10, 9,  '13:00:00', '14:45:00'),
(36, 10, 21, '15:15:00', '17:00:00'),

-- Route 10 & 22 (Dharapuram <-> Pennagaram)
(37, 10, 10, '05:00:00', '07:00:00'),
(38, 10, 22, '07:30:00', '09:30:00'),
(39, 1,  10, '12:00:00', '14:00:00'),
(40, 1,  22, '14:30:00', '16:30:00'),

-- Route 11 & 23 (Pennagaram <-> Dharmapuri)
(41, 1, 11, '06:15:00', '07:05:00'),
(42, 1, 23, '07:30:00', '08:20:00'),
(43, 2, 11, '13:00:00', '13:50:00'),
(44, 2, 23, '14:15:00', '15:05:00'),

-- Route 12 & 24 (Dharmapuri <-> Salem)
(45, 3, 12, '05:30:00', '07:00:00'),
(46, 3, 24, '07:30:00', '09:00:00'),
(47, 4, 12, '12:15:00', '13:45:00'),
(48, 4, 24, '14:15:00', '15:45:00'),

-- Route 25 & 26 (Salem <-> Attur)
(49, 5, 25, '08:00:00', '09:15:00'),
(50, 5, 26, '09:45:00', '11:00:00'),
(51, 6, 25, '16:30:00', '17:45:00'),
(52, 6, 26, '18:15:00', '19:30:00'),

-- Route 27 & 28 (Salem <-> Mettur)
(53, 7, 27, '06:00:00', '07:15:00'),
(54, 7, 28, '07:45:00', '09:00:00'),
(55, 8, 27, '15:00:00', '16:15:00'),
(56, 8, 28, '16:45:00', '18:00:00'),

-- Route 29 & 30 (Dharmapuri <-> Harur)
(57, 9,  29, '06:30:00', '07:30:00'),
(58, 9,  30, '08:00:00', '09:00:00'),
(59, 10, 29, '17:00:00', '18:00:00'),
(60, 10, 30, '18:30:00', '19:30:00'),

-- Route 31 & 32 (Hosur <-> Pennagaram)
(61, 1, 31, '05:00:00', '07:00:00'),
(62, 1, 32, '07:30:00', '09:30:00'),
(63, 2, 31, '16:00:00', '18:00:00'),
(64, 2, 32, '18:30:00', '20:30:00');


INSERT INTO `User` (User_ID, User_Name, Email, Password, Role) VALUES
(1, 'valli', 'valli@srbsms.com', 'admin123', 'Admin'),
(2, 'Ravi', 'ravi@gmail.com', 'ravi123', 'User'),
(3, 'Kumar', 'kumar@gmail.com', 'kumar123', 'User'),
(4, 'Priya', 'priya@gmail.com', 'priya123', 'User'),
(5, 'Arun', 'arun@gmail.com', 'arun123', 'User'),
(6, 'Divya', 'divya@gmail.com', 'divya123', 'User');

-- ============================================================================
-- 3. PHASE 2 QUERIES (Data Cleaning, Constraints, Filters, Aggregations)
-- ============================================================================

-- Data Cleaning: Detect NULL
SELECT Driver_ID, Driver_Name, Phone_Number FROM Driver WHERE Phone_Number IS NULL;

-- Data Cleaning: Update NULL
UPDATE Driver SET Phone_Number = '9876543214' WHERE Driver_ID = 5;

-- Verify Cleaned Data
SELECT Driver_ID, Driver_Name, Phone_Number FROM Driver WHERE Driver_ID = 5;

update driver
set phone_number=null
where driver_id=5;

select * from driver;

-- Test CHECK Constraint (Triggers Error Code 3819)
-- INSERT INTO Route (Route_ID, Source, Destination, Distance) VALUES (99, 'Pennagaram', 'Palacode', -25.00);

-- Filter Queries (WHERE & ORDER BY)
SELECT * FROM Route WHERE Distance > 50 ORDER BY Distance DESC;
SELECT * FROM Driver ORDER BY Salary DESC;

-- Aggregate Functions
SELECT 
    COUNT(*) AS Total_Routes, 
    AVG(Distance) AS Average_KM, 
    MAX(Distance) AS Longest_KM, 
    MIN(Distance) AS Shortest_KM 
FROM Route;

SELECT SUM(Salary) AS Total_Driver_Payroll FROM Driver;

-- ============================================================================
-- 4. PHASE 3 QUERIES (Joins, Subqueries, Views, Routines)
-- ============================================================================

-- Joins
SELECT 
    s.Schedule_ID, b.Bus_Number, b.Bus_Name, r.Source, r.Destination, r.Distance, s.Departure_Time, s.Arrival_Time
FROM Schedule s
JOIN Bus b ON s.Bus_ID = b.Bus_ID
JOIN Route r ON s.Route_ID = r.Route_ID
ORDER BY s.Departure_Time;

SELECT v.Village_ID, v.Village_Name, d.District_Name
FROM Village v
JOIN District d ON v.District_ID = d.District_ID;

SELECT b.Bus_Number, b.Bus_Name, d.Driver_Name, c.Conductor_Name
FROM Bus b
LEFT JOIN Driver d ON b.Bus_ID = d.Bus_ID
LEFT JOIN Conductor c ON b.Bus_ID = c.Bus_ID;

-- Subqueries
SELECT * FROM Route WHERE Distance > (SELECT AVG(Distance) FROM Route);

SELECT Bus_ID, Bus_Number, Bus_Name 
FROM Bus 
WHERE Bus_ID IN (SELECT Bus_ID FROM Schedule GROUP BY Bus_ID HAVING COUNT(*) > 1);

-- View
CREATE OR REPLACE VIEW Bus_Schedule_Summary AS
SELECT 
    s.Schedule_ID, b.Bus_Number, b.Bus_Name, r.Source, r.Destination, s.Departure_Time, s.Arrival_Time, r.Distance
FROM Schedule s
JOIN Bus b ON s.Bus_ID = b.Bus_ID
JOIN Route r ON s.Route_ID = r.Route_ID;

SELECT * FROM Bus_Schedule_Summary;

-- Stored Function
DELIMITER $$
DROP FUNCTION IF EXISTS GetBusScheduleCount$$ CREATE FUNCTION GetBusScheduleCount(p_bus_id INT)  RETURNS INT DETERMINISTIC READS SQL DATA BEGIN     DECLARE total INT;     SELECT COUNT(*) INTO total FROM Schedule WHERE Bus_ID = p_bus_id;     RETURN total; END$$

-- Stored Procedure
DROP PROCEDURE IF EXISTS AddBusSchedule$$ CREATE PROCEDURE AddBusSchedule(     IN p_schedule_id INT,     IN p_bus_id INT,     IN p_route_id INT,     IN p_dep TIME,     IN p_arr TIME ) BEGIN     INSERT INTO Schedule (Schedule_ID, Bus_ID, Route_ID, Departure_Time, Arrival_Time)     VALUES (p_schedule_id, p_bus_id, p_route_id, p_dep, p_arr); END$$
DELIMITER ;

-- Test Routines
SELECT Bus_ID, Bus_Number, GetBusScheduleCount(Bus_ID) AS Total_Trips FROM Bus;
CALL AddBusSchedule(65, 1, 1, '21:00:00', '21:45:00');
-- ============================================================================
-- 5. PHASE 4 QUERIES (Transactions, Concurrency, Validation)
-- ============================================================================

-- Transaction COMMIT with SAVEPOINT
START TRANSACTION;
UPDATE Driver SET Bus_ID = 2 WHERE Driver_ID = 2;
SAVEPOINT DriverAssigned;
INSERT INTO Schedule (Schedule_ID, Bus_ID, Route_ID, Departure_Time, Arrival_Time)
VALUES (66, 2, 1, '22:00:00', '22:45:00');
COMMIT;

-- Transaction ROLLBACK TO SAVEPOINT
START TRANSACTION;
UPDATE Driver SET Salary = 30000  WHERE Driver_ID = 1;
Rollback;
SAVEPOINT SalaryUpdated;
INSERT INTO Schedule (Schedule_ID, Bus_ID, Route_ID, Departure_Time, Arrival_Time)
VALUES (999, 1, 1, '23:30:00', '00:15:00');
ROLLBACK TO SalaryUpdated;
COMMIT;
 select * from driver;
-- Verify Rollback (Should return 0 rows)
SELECT * FROM Schedule WHERE Schedule_ID = 999;

-- Concurrency Verification
SELECT @@transaction_isolation AS 'System_Isolation_Level';

-- System Dataset Summary
SELECT 'District' AS Table_Name, COUNT(*) AS Total_Records FROM District
UNION ALL
SELECT 'Village', COUNT(*) FROM Village
UNION ALL
SELECT 'Bus', COUNT(*) FROM Bus
UNION ALL
SELECT 'Driver', COUNT(*) FROM Driver
UNION ALL
SELECT 'Conductor', COUNT(*) FROM Conductor
UNION ALL
SELECT 'Route', COUNT(*) FROM Route
UNION ALL
SELECT 'Schedule', COUNT(*) FROM Schedule
UNION ALL
SELECT 'User', COUNT(*) FROM `User`;



-- ============================================================================
-- SMART RURAL BUS SCHEDULE MANAGEMENT SYSTEM (SRBSMS)
-- Phase 1: Complete Normalization Script (UNF -> 1NF -> 2NF -> 3NF)
-- Database: srbsms_db
-- ============================================================================

CREATE DATABASE IF NOT EXISTS srbsms_db;
USE srbsms_db;

-- ============================================================================
-- 1. UNNORMALIZED FORM (UNF)
-- Contains multi-valued repeating groups in timings and village names.
-- ============================================================================
DROP TABLE IF EXISTS bus_data_unf;

CREATE TABLE bus_data_unf (
    Bus_ID INT,
    Bus_Number VARCHAR(20),
    Bus_Name VARCHAR(50),
    Driver_Name VARCHAR(50),
    Conductor_Name VARCHAR(50),
    Source VARCHAR(50),
    Destination VARCHAR(50),
    Departure_Times VARCHAR(100),
    Arrival_Times VARCHAR(100),
    Village_Names VARCHAR(200),
    District_Name VARCHAR(50)
);

INSERT INTO bus_data_unf VALUES
(1, 'TN29A1001', 'Dharmapuri Express', 'Ramesh Kumar', 'Kannan', 'Pennagaram', 'Palacode', '06:00,08:00,11:00', '06:45,08:45,11:45', 'Pennagaram,Palacode,Harur', 'Dharmapuri');

-- Verification Query (Screenshot: Before 1NF)
SELECT * FROM srbsms_db.bus_data_unf;


-- ============================================================================
-- 2. FIRST NORMAL FORM (1NF)
-- Eliminates repeating groups: timings are split into atomic individual rows.
-- ============================================================================
DROP TABLE IF EXISTS schedule_1nf;

CREATE TABLE schedule_1nf (
    Schedule_ID INT PRIMARY KEY,
    Bus_ID INT,
    Bus_Number VARCHAR(20),
    Bus_Name VARCHAR(50),
    Source VARCHAR(50),
    Destination VARCHAR(50),
    Departure_Time TIME,
    Arrival_Time TIME
);

INSERT INTO schedule_1nf VALUES
(1, 1, 'TN29A1001', 'Dharmapuri Express', 'Pennagaram', 'Palacode', '06:00:00', '06:45:00'),
(2, 1, 'TN29A1001', 'Dharmapuri Express', 'Pennagaram', 'Palacode', '08:00:00', '08:45:00'),
(3, 1, 'TN29A1001', 'Dharmapuri Express', 'Pennagaram', 'Palacode', '11:00:00', '11:45:00');

-- Verification Query (Screenshot: After Applying 1NF / Before 2NF)
SELECT * FROM srbsms_db.schedule_1nf;


-- ============================================================================
-- 3. SECOND NORMAL FORM (2NF)
-- Eliminates partial dependency:
-- Bus_Number and Bus_Name depend only on Bus_ID, not the full composite key.
-- Decomposed into bus_2nf and schedule_2nf.
-- ============================================================================
DROP TABLE IF EXISTS schedule_2nf;
DROP TABLE IF EXISTS bus_2nf;

CREATE TABLE bus_2nf (
    Bus_ID INT PRIMARY KEY,
    Bus_Number VARCHAR(20),
    Bus_Name VARCHAR(50)
);

INSERT INTO bus_2nf VALUES
(1, 'TN29A1001', 'Dharmapuri Express');

CREATE TABLE schedule_2nf (
    Schedule_ID INT PRIMARY KEY,
    Bus_ID INT,
    Departure_Time TIME,
    Arrival_Time TIME,
    FOREIGN KEY (Bus_ID) REFERENCES bus_2nf(Bus_ID)
);

INSERT INTO schedule_2nf VALUES
(1, 1, '06:00:00', '06:45:00'),
(2, 1, '08:00:00', '08:45:00'),
(3, 1, '11:00:00', '11:45:00');

-- Verification Queries (Screenshots: After Applying 2NF)
SELECT * FROM srbsms_db.bus_2nf;
SELECT * FROM srbsms_db.schedule_2nf;


-- ============================================================================
-- 4. THIRD NORMAL FORM (3NF)
-- Eliminates transitive dependency:
-- Village_ID -> District_ID and District_ID -> District_Name
-- ============================================================================

-- Before 3NF demonstration table
DROP TABLE IF EXISTS Village_Before_3NF;

CREATE TABLE Village_Before_3NF (
    Village_ID INT PRIMARY KEY,
    Village_Name VARCHAR(50),
    District_ID INT,
    District_Name VARCHAR(50)
);

INSERT INTO Village_Before_3NF VALUES
(101, 'Pennagaram', 1, 'Dharmapuri'),
(102, 'Palacode',   1, 'Dharmapuri'),
(103, 'Harur',      1, 'Dharmapuri'),
(201, 'Mettur',     2, 'Salem'),
(202, 'Omalur',     2, 'Salem'),
(301, 'Hosur',      3, 'Krishnagiri');

-- Verification Query (Screenshot: Before 3NF)
SELECT * FROM Village_Before_3NF;


-- After 3NF decomposition tables
DROP TABLE IF EXISTS village_3nf;
DROP TABLE IF EXISTS district_3nf;

CREATE TABLE district_3nf (
    District_ID INT PRIMARY KEY,
    District_Name VARCHAR(50) NOT NULL
);

INSERT INTO district_3nf VALUES
(1, 'Dharmapuri'),
(3, 'Krishnagiri'),
(2, 'Salem');

CREATE TABLE village_3nf (
    Village_ID INT PRIMARY KEY,
    Village_Name VARCHAR(50) NOT NULL,
    District_ID INT,
    FOREIGN KEY (District_ID) REFERENCES district_3nf(District_ID)
);

INSERT INTO village_3nf VALUES
(101, 'Pennagaram', 1),
(102, 'Palacode',   1),
(103, 'Harur',      1),
(201, 'Mettur',     2),
(202, 'Omalur',     2),
(301, 'Hosur',      3);

-- Verification Queries (Screenshots: After Applying 3NF)
SELECT * FROM srbsms_db.district_3nf;
SELECT * FROM srbsms_db.village_3nf;


