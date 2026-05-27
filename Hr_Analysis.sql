-- ============================================================
--   SQL BUSINESS CASE STUDY — HR & EMPLOYEE ANALYTICS
--   Tool    : MySQL
--   Dataset : HR Employee Data (created from scratch below)
--   Author  : Bhakti Parte

-- ============================================================
-- SECTION 1 — CREATE DATABASE & TABLES
-- ============================================================

CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

-- TABLE 1: employees
CREATE TABLE IF NOT EXISTS employees (
    emp_id          INT PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    gender          ENUM('Male', 'Female', 'Other'),
    age             INT,
    email           VARCHAR(100),
    phone           VARCHAR(20),
    hire_date       DATE,
    department      VARCHAR(50),
    job_title       VARCHAR(60),
    job_level       ENUM('Junior', 'Mid', 'Senior', 'Lead', 'Manager', 'Director'),
    employment_type ENUM('Full-Time', 'Part-Time', 'Contract'),
    status          ENUM('Active', 'Resigned', 'Terminated', 'Retired'),
    manager_id      INT,
    location        VARCHAR(50)
);

-- TABLE 2: salaries
CREATE TABLE IF NOT EXISTS salaries (
    salary_id       INT PRIMARY KEY AUTO_INCREMENT,
    emp_id          INT,
    base_salary     DECIMAL(10,2),
    bonus           DECIMAL(10,2),
    currency        VARCHAR(5) DEFAULT 'INR',
    effective_date  DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- TABLE 3: performance
CREATE TABLE IF NOT EXISTS performance (
    perf_id         INT PRIMARY KEY AUTO_INCREMENT,
    emp_id          INT,
    review_year     INT,
    rating          ENUM('1-Poor', '2-Below Average', '3-Average', '4-Good', '5-Excellent'),
    goals_met_pct   DECIMAL(5,2),
    training_hours  INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- TABLE 4: attrition
CREATE TABLE IF NOT EXISTS attrition (
    attr_id         INT PRIMARY KEY AUTO_INCREMENT,
    emp_id          INT,
    exit_date       DATE,
    exit_reason     VARCHAR(100),
    exit_type       ENUM('Voluntary', 'Involuntary', 'Retirement'),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);


-- ============================================================
-- SECTION 2 — INSERT SAMPLE DATA (50 Employees)
-- ============================================================

INSERT INTO employees
(first_name, last_name, gender, age, email, phone, hire_date,
 department, job_title, job_level, employment_type, status, manager_id, location)
VALUES
('Aarav',    'Sharma',    'Male',   28, 'aarav.sharma@company.com',    '9876543201', '2019-03-15', 'Engineering',   'Software Engineer',      'Mid',     'Full-Time', 'Active',     5,  'Mumbai'),
('Priya',    'Mehta',     'Female', 34, 'priya.mehta@company.com',     '9876543202', '2017-07-01', 'HR',            'HR Manager',             'Manager', 'Full-Time', 'Active',     NULL,'Mumbai'),
('Rohan',    'Verma',     'Male',   26, 'rohan.verma@company.com',     '9876543203', '2021-01-10', 'Engineering',   'Junior Developer',       'Junior',  'Full-Time', 'Active',     5,  'Pune'),
('Sneha',    'Patil',     'Female', 31, 'sneha.patil@company.com',     '9876543204', '2018-05-20', 'Sales',         'Sales Executive',        'Mid',     'Full-Time', 'Active',     8,  'Delhi'),
('Karan',    'Singh',     'Male',   40, 'karan.singh@company.com',     '9876543205', '2015-09-01', 'Engineering',   'Engineering Lead',       'Lead',    'Full-Time', 'Active',     NULL,'Mumbai'),
('Divya',    'Nair',      'Female', 29, 'divya.nair@company.com',      '9876543206', '2020-06-15', 'Marketing',     'Marketing Analyst',      'Mid',     'Full-Time', 'Active',     9,  'Bengaluru'),
('Arjun',    'Reddy',     'Male',   45, 'arjun.reddy@company.com',     '9876543207', '2012-02-01', 'Finance',       'Finance Director',       'Director','Full-Time', 'Active',     NULL,'Mumbai'),
('Meera',    'Joshi',     'Female', 38, 'meera.joshi@company.com',     '9876543208', '2016-11-10', 'Sales',         'Sales Manager',          'Manager', 'Full-Time', 'Active',     NULL,'Delhi'),
('Vikram',   'Pillai',    'Male',   36, 'vikram.pillai@company.com',   '9876543209', '2016-04-05', 'Marketing',     'Marketing Manager',      'Manager', 'Full-Time', 'Active',     NULL,'Bengaluru'),
('Ananya',   'Das',       'Female', 27, 'ananya.das@company.com',      '9876543210', '2021-08-20', 'Engineering',   'Junior Developer',       'Junior',  'Full-Time', 'Active',     5,  'Pune'),
('Siddharth','Kulkarni',  'Male',   33, 'sid.kulkarni@company.com',    '9876543211', '2018-03-12', 'Engineering',   'Senior Developer',       'Senior',  'Full-Time', 'Active',     5,  'Mumbai'),
('Kavya',    'Iyer',      'Female', 30, 'kavya.iyer@company.com',      '9876543212', '2019-10-01', 'HR',            'HR Analyst',             'Mid',     'Full-Time', 'Active',     2,  'Mumbai'),
('Aditya',   'Bhatt',     'Male',   24, 'aditya.bhatt@company.com',    '9876543213', '2022-06-01', 'Sales',         'Sales Trainee',          'Junior',  'Full-Time', 'Active',     8,  'Delhi'),
('Pooja',    'Shah',      'Female', 42, 'pooja.shah@company.com',      '9876543214', '2013-09-15', 'Finance',       'Senior Accountant',      'Senior',  'Full-Time', 'Active',     7,  'Mumbai'),
('Nikhil',   'Tiwari',    'Male',   29, 'nikhil.tiwari@company.com',   '9876543215', '2020-02-10', 'Engineering',   'Software Engineer',      'Mid',     'Full-Time', 'Active',     5,  'Pune'),
('Ritu',     'Gupta',     'Female', 35, 'ritu.gupta@company.com',      '9876543216', '2017-12-01', 'Marketing',     'Content Strategist',     'Senior',  'Full-Time', 'Active',     9,  'Bengaluru'),
('Manish',   'Agarwal',   'Male',   50, 'manish.agarwal@company.com',  '9876543217', '2010-01-15', 'Engineering',   'Engineering Director',   'Director','Full-Time', 'Active',     NULL,'Mumbai'),
('Shruti',   'Desai',     'Female', 28, 'shruti.desai@company.com',    '9876543218', '2021-03-22', 'Sales',         'Sales Executive',        'Mid',     'Full-Time', 'Active',     8,  'Hyderabad'),
('Rahul',    'Pandey',    'Male',   32, 'rahul.pandey@company.com',    '9876543219', '2019-07-08', 'Finance',       'Finance Analyst',        'Mid',     'Full-Time', 'Active',     7,  'Mumbai'),
('Nisha',    'Chopra',    'Female', 26, 'nisha.chopra@company.com',    '9876543220', '2022-01-05', 'HR',            'HR Executive',           'Junior',  'Full-Time', 'Active',     2,  'Delhi'),
('Varun',    'Bose',      'Male',   37, 'varun.bose@company.com',      '9876543221', '2016-06-20', 'Engineering',   'Senior Developer',       'Senior',  'Full-Time', 'Resigned',   5,  'Pune'),
('Lakshmi',  'Menon',     'Female', 44, 'lakshmi.menon@company.com',   '9876543222', '2011-08-10', 'HR',            'HR Director',            'Director','Full-Time', 'Active',     NULL,'Mumbai'),
('Harish',   'Kumar',     'Male',   31, 'harish.kumar@company.com',    '9876543223', '2019-11-01', 'Sales',         'Sales Executive',        'Mid',     'Full-Time', 'Resigned',   8,  'Chennai'),
('Tanvi',    'Rao',       'Female', 25, 'tanvi.rao@company.com',       '9876543224', '2022-09-15', 'Marketing',     'Marketing Executive',    'Junior',  'Full-Time', 'Active',     9,  'Bengaluru'),
('Deepak',   'Mishra',    'Male',   39, 'deepak.mishra@company.com',   '9876543225', '2015-04-01', 'Finance',       'Finance Manager',        'Manager', 'Full-Time', 'Active',     7,  'Mumbai'),
('Ankita',   'Jain',      'Female', 27, 'ankita.jain@company.com',     '9876543226', '2021-05-10', 'Engineering',   'Junior Developer',       'Junior',  'Full-Time', 'Resigned',   5,  'Pune'),
('Suresh',   'Naidu',     'Male',   55, 'suresh.naidu@company.com',    '9876543227', '2008-03-01', 'Engineering',   'Principal Engineer',     'Lead',    'Full-Time', 'Retired',    17, 'Mumbai'),
('Geeta',    'Pillai',    'Female', 33, 'geeta.pillai@company.com',    '9876543228', '2018-08-20', 'Sales',         'Senior Sales Executive', 'Senior',  'Full-Time', 'Active',     8,  'Delhi'),
('Rohit',    'Saxena',    'Male',   30, 'rohit.saxena@company.com',    '9876543229', '2020-10-12', 'Marketing',     'Digital Marketer',       'Mid',     'Full-Time', 'Active',     9,  'Bengaluru'),
('Pallavi',  'Ghosh',     'Female', 28, 'pallavi.ghosh@company.com',   '9876543230', '2021-02-28', 'Finance',       'Finance Executive',      'Junior',  'Full-Time', 'Active',     25, 'Kolkata'),
('Aakash',   'Yadav',     'Male',   23, 'aakash.yadav@company.com',    '9876543231', '2023-01-10', 'Engineering',   'Intern Developer',       'Junior',  'Contract',  'Active',     5,  'Pune'),
('Simran',   'Kaur',      'Female', 29, 'simran.kaur@company.com',     '9876543232', '2020-07-01', 'HR',            'HR Executive',           'Mid',     'Full-Time', 'Active',     2,  'Delhi'),
('Abhijit',  'Dutta',     'Male',   43, 'abhijit.dutta@company.com',   '9876543233', '2013-05-15', 'Sales',         'Sales Director',         'Director','Full-Time', 'Active',     NULL,'Kolkata'),
('Ishaan',   'Trivedi',   'Male',   26, 'ishaan.trivedi@company.com',  '9876543234', '2022-04-04', 'Engineering',   'Junior Developer',       'Junior',  'Full-Time', 'Terminated', 5,  'Pune'),
('Rashmi',   'Shetty',    'Female', 36, 'rashmi.shetty@company.com',   '9876543235', '2017-01-20', 'Marketing',     'Brand Manager',          'Senior',  'Full-Time', 'Active',     9,  'Bengaluru'),
('Sachin',   'Wagh',      'Male',   32, 'sachin.wagh@company.com',     '9876543236', '2019-09-30', 'Finance',       'Finance Analyst',        'Mid',     'Full-Time', 'Resigned',   25, 'Mumbai'),
('Usha',     'Nambiar',   'Female', 48, 'usha.nambiar@company.com',    '9876543237', '2009-06-01', 'HR',            'Senior HR Manager',      'Manager', 'Full-Time', 'Active',     22, 'Mumbai'),
('Gaurav',   'Tomar',     'Male',   27, 'gaurav.tomar@company.com',    '9876543238', '2021-11-15', 'Sales',         'Sales Executive',        'Mid',     'Full-Time', 'Active',     8,  'Delhi'),
('Swati',    'Kulkarni',  'Female', 31, 'swati.kulkarni@company.com',  '9876543239', '2019-04-08', 'Engineering',   'Software Engineer',      'Mid',     'Full-Time', 'Active',     5,  'Pune'),
('Pranav',   'Joshi',     'Male',   35, 'pranav.joshi@company.com',    '9876543240', '2017-08-14', 'Marketing',     'Marketing Analyst',      'Senior',  'Full-Time', 'Active',     9,  'Bengaluru'),
('Meenal',   'Shinde',    'Female', 24, 'meenal.shinde@company.com',   '9876543241', '2023-03-01', 'Sales',         'Sales Trainee',          'Junior',  'Full-Time', 'Active',     8,  'Hyderabad'),
('Tarun',    'Oberoi',    'Male',   38, 'tarun.oberoi@company.com',    '9876543242', '2015-12-10', 'Engineering',   'Senior Developer',       'Senior',  'Full-Time', 'Active',     5,  'Mumbai'),
('Neha',     'Srivastava','Female', 30, 'neha.srivastava@company.com', '9876543243', '2020-03-18', 'Finance',       'Finance Analyst',        'Mid',     'Full-Time', 'Active',     25, 'Delhi'),
('Rajan',    'Batra',     'Male',   52, 'rajan.batra@company.com',     '9876543244', '2007-10-01', 'Engineering',   'VP Engineering',         'Director','Full-Time', 'Active',     NULL,'Mumbai'),
('Chandni',  'Lal',       'Female', 29, 'chandni.lal@company.com',     '9876543245', '2021-06-22', 'HR',            'HR Executive',           'Junior',  'Part-Time', 'Active',     2,  'Delhi'),
('Yash',     'Gaikwad',   'Male',   28, 'yash.gaikwad@company.com',    '9876543246', '2021-09-01', 'Marketing',     'SEO Analyst',            'Mid',     'Full-Time', 'Active',     9,  'Pune'),
('Preeti',   'Bansal',    'Female', 41, 'preeti.bansal@company.com',   '9876543247', '2014-02-17', 'Sales',         'Senior Sales Manager',   'Manager', 'Full-Time', 'Active',     33, 'Kolkata'),
('Ajay',     'Pawar',     'Male',   34, 'ajay.pawar@company.com',      '9876543248', '2018-07-09', 'Engineering',   'Software Engineer',      'Senior',  'Full-Time', 'Resigned',   5,  'Pune'),
('Komal',    'Rathi',     'Female', 26, 'komal.rathi@company.com',     '9876543249', '2022-08-15', 'Marketing',     'Content Writer',         'Junior',  'Contract',  'Active',     9,  'Bengaluru'),
('Vivek',    'Misra',     'Male',   33, 'vivek.misra@company.com',     '9876543250', '2018-10-01', 'Finance',       'Senior Finance Analyst', 'Senior',  'Full-Time', 'Active',     25, 'Mumbai');


-- Insert Salaries
INSERT INTO salaries (emp_id, base_salary, bonus, effective_date) VALUES
(1,750000,60000,'2023-01-01'),(2,1200000,120000,'2023-01-01'),(3,480000,25000,'2023-01-01'),
(4,650000,50000,'2023-01-01'),(5,1500000,180000,'2023-01-01'),(6,700000,55000,'2023-01-01'),
(7,2500000,400000,'2023-01-01'),(8,1300000,130000,'2023-01-01'),(9,1250000,125000,'2023-01-01'),
(10,460000,20000,'2023-01-01'),(11,1100000,100000,'2023-01-01'),(12,680000,45000,'2023-01-01'),
(13,400000,15000,'2023-01-01'),(14,1050000,90000,'2023-01-01'),(15,720000,58000,'2023-01-01'),
(16,950000,80000,'2023-01-01'),(17,2800000,450000,'2023-01-01'),(18,680000,50000,'2023-01-01'),
(19,760000,60000,'2023-01-01'),(20,430000,18000,'2023-01-01'),(21,980000,85000,'2023-01-01'),
(22,2200000,300000,'2023-01-01'),(23,660000,48000,'2023-01-01'),(24,480000,22000,'2023-01-01'),
(25,1400000,150000,'2023-01-01'),(26,450000,20000,'2023-01-01'),(27,1800000,200000,'2023-01-01'),
(28,890000,75000,'2023-01-01'),(29,710000,55000,'2023-01-01'),(30,500000,28000,'2023-01-01'),
(31,350000,10000,'2023-01-01'),(32,690000,52000,'2023-01-01'),(33,3000000,500000,'2023-01-01'),
(34,420000,15000,'2023-01-01'),(35,1050000,95000,'2023-01-01'),(36,730000,60000,'2023-01-01'),
(37,1900000,250000,'2023-01-01'),(38,730000,58000,'2023-01-01'),(39,780000,65000,'2023-01-01'),
(40,860000,72000,'2023-01-01'),(41,390000,14000,'2023-01-01'),(42,1150000,110000,'2023-01-01'),
(43,760000,62000,'2023-01-01'),(44,3500000,600000,'2023-01-01'),(45,420000,16000,'2023-01-01'),
(46,660000,50000,'2023-01-01'),(47,1600000,180000,'2023-01-01'),(48,950000,80000,'2023-01-01'),
(49,440000,18000,'2023-01-01'),(50,990000,85000,'2023-01-01');


-- Insert Performance Reviews
INSERT INTO performance (emp_id, review_year, rating, goals_met_pct, training_hours) VALUES
(1,2023,'4-Good',88.5,32),(2,2023,'5-Excellent',95.0,40),(3,2023,'3-Average',72.0,20),
(4,2023,'4-Good',85.0,28),(5,2023,'5-Excellent',97.0,45),(6,2023,'4-Good',82.0,30),
(7,2023,'5-Excellent',96.0,50),(8,2023,'4-Good',88.0,35),(9,2023,'4-Good',84.0,30),
(10,2023,'3-Average',68.0,18),(11,2023,'4-Good',87.0,32),(12,2023,'4-Good',83.0,28),
(13,2023,'2-Below Average',55.0,12),(14,2023,'5-Excellent',92.0,38),(15,2023,'4-Good',86.0,30),
(16,2023,'5-Excellent',93.0,42),(17,2023,'5-Excellent',98.0,55),(18,2023,'3-Average',74.0,22),
(19,2023,'4-Good',85.0,30),(20,2023,'3-Average',70.0,18),(21,2023,'4-Good',86.0,32),
(22,2023,'5-Excellent',96.0,48),(23,2023,'3-Average',73.0,22),(24,2023,'4-Good',80.0,26),
(25,2023,'5-Excellent',94.0,44),(26,2023,'2-Below Average',58.0,14),(27,2023,'5-Excellent',97.0,52),
(28,2023,'4-Good',87.0,33),(29,2023,'3-Average',75.0,24),(30,2023,'3-Average',71.0,20),
(31,2023,'3-Average',69.0,16),(32,2023,'4-Good',84.0,28),(33,2023,'5-Excellent',99.0,60),
(34,2023,'1-Poor',42.0,8),(35,2023,'4-Good',86.0,32),(36,2023,'3-Average',76.0,24),
(37,2023,'5-Excellent',95.0,46),(38,2023,'4-Good',83.0,30),(39,2023,'4-Good',85.0,32),
(40,2023,'4-Good',87.0,34),(41,2023,'3-Average',67.0,16),(42,2023,'5-Excellent',94.0,44),
(43,2023,'4-Good',84.0,30),(44,2023,'5-Excellent',98.0,58),(45,2023,'3-Average',72.0,20),
(46,2023,'4-Good',81.0,28),(47,2023,'5-Excellent',95.0,46),(48,2023,'4-Good',88.0,34),
(49,2023,'2-Below Average',56.0,12),(50,2023,'4-Good',86.0,32);


-- Insert Attrition Records
INSERT INTO attrition (emp_id, exit_date, exit_reason, exit_type) VALUES
(21,'2023-08-31','Better opportunity elsewhere','Voluntary'),
(23,'2023-06-15','Personal reasons','Voluntary'),
(26,'2023-04-30','Relocation','Voluntary'),
(27,'2023-12-31','Retirement','Retirement'),
(34,'2023-09-10','Performance issues','Involuntary'),
(36,'2023-11-20','Higher salary offer','Voluntary'),
(48,'2023-10-05','Career change','Voluntary');


-- ============================================================
-- SECTION 3 — BASIC QUERIES
-- ============================================================

-- Q1: How many employees are in each department?
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
ORDER BY total_employees DESC;

-- Q2: Gender split across the company
SELECT
    gender,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM employees
GROUP BY gender;

-- Q3: All active employees with department and job title
SELECT
    emp_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    department, job_title, job_level, location
FROM employees
WHERE status = 'Active'
ORDER BY department, job_level;

-- Q4: Headcount by employment type
SELECT employment_type, COUNT(*) AS count
FROM employees
GROUP BY employment_type;


-- ============================================================
-- SECTION 4 — SALARY ANALYSIS
-- ============================================================

-- Q5: Avg, min, max salary by department
SELECT
    e.department,
    ROUND(AVG(s.base_salary), 0) AS avg_salary,
    MIN(s.base_salary)            AS min_salary,
    MAX(s.base_salary)            AS max_salary,
    ROUND(AVG(s.bonus), 0)       AS avg_bonus
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY e.department
ORDER BY avg_salary DESC;

-- Q6: Top 10 highest paid employees
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department, e.job_title,
    s.base_salary, s.bonus,
    (s.base_salary + s.bonus) AS total_compensation
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
ORDER BY total_compensation DESC
LIMIT 10;

-- Q7: Avg salary by job level
SELECT
    e.job_level,
    COUNT(*) AS headcount,
    ROUND(AVG(s.base_salary), 0) AS avg_base_salary,
    ROUND(AVG(s.bonus), 0)       AS avg_bonus
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY e.job_level
ORDER BY avg_base_salary DESC;

-- Q8: Gender pay gap — avg salary by gender per department
SELECT
    e.department, e.gender,
    ROUND(AVG(s.base_salary), 0) AS avg_salary,
    COUNT(*) AS headcount
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY e.department, e.gender
ORDER BY e.department, e.gender;

-- Q9: Employees earning above company average (Window Function)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department, e.job_title,
    s.base_salary,
    ROUND(AVG(s.base_salary) OVER(), 0) AS company_avg_salary,
    ROUND(s.base_salary - AVG(s.base_salary) OVER(), 0) AS diff_from_avg
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
WHERE s.base_salary > (SELECT AVG(base_salary) FROM salaries)
ORDER BY s.base_salary DESC;


-- ============================================================
-- SECTION 5 — PERFORMANCE ANALYSIS
-- ============================================================

-- Q10: Performance rating distribution
SELECT
    rating,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM performance
GROUP BY rating
ORDER BY rating;

-- Q11: Avg performance and training hours by department
SELECT
    e.department,
    ROUND(AVG(p.goals_met_pct), 1)  AS avg_goals_met_pct,
    ROUND(AVG(p.training_hours), 1) AS avg_training_hours,
    COUNT(*) AS employee_count
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
GROUP BY e.department
ORDER BY avg_goals_met_pct DESC;

-- Q12: Top performers with salary
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department, e.job_title,
    p.rating, p.goals_met_pct, s.base_salary
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
JOIN salaries   s ON e.emp_id = s.emp_id
WHERE p.rating = '5-Excellent'
ORDER BY p.goals_met_pct DESC;

-- Q13: Are high performers paid fairly?
SELECT
    p.rating,
    COUNT(*) AS employee_count,
    ROUND(AVG(s.base_salary), 0)  AS avg_salary,
    ROUND(AVG(p.goals_met_pct),1) AS avg_goals_met
FROM performance p
JOIN salaries s ON p.emp_id = s.emp_id
GROUP BY p.rating
ORDER BY p.rating DESC;


-- ============================================================
-- SECTION 6 — ATTRITION ANALYSIS
-- ============================================================

-- Q14: Overall attrition rate
SELECT
    COUNT(DISTINCT a.emp_id) AS total_exits,
    (SELECT COUNT(*) FROM employees) AS total_employees,
    ROUND(COUNT(DISTINCT a.emp_id) * 100.0 /
          (SELECT COUNT(*) FROM employees), 1) AS attrition_rate_pct
FROM attrition a;

-- Q15: Attrition by department
SELECT
    e.department,
    COUNT(a.attr_id) AS exits,
    COUNT(e.emp_id)  AS total_in_dept,
    ROUND(COUNT(a.attr_id) * 100.0 / COUNT(e.emp_id), 1) AS attrition_rate_pct
FROM employees e
LEFT JOIN attrition a ON e.emp_id = a.emp_id
GROUP BY e.department
ORDER BY attrition_rate_pct DESC;

-- Q16: Attrition by exit type and reason
SELECT exit_type, exit_reason, COUNT(*) AS count
FROM attrition
GROUP BY exit_type, exit_reason
ORDER BY exit_type, count DESC;

-- Q17: Were employees who left high or low performers?
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department, p.rating, p.goals_met_pct,
    a.exit_reason, a.exit_type
FROM attrition a
JOIN employees   e ON a.emp_id = e.emp_id
JOIN performance p ON a.emp_id = p.emp_id
ORDER BY p.goals_met_pct DESC;


-- ============================================================
-- SECTION 7 — ADVANCED: WINDOW FUNCTIONS & CTEs
-- ============================================================

-- Q18: Rank employees by salary within each department
SELECT
    e.department,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.job_title, s.base_salary,
    RANK() OVER (PARTITION BY e.department
                 ORDER BY s.base_salary DESC) AS dept_salary_rank
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
ORDER BY e.department, dept_salary_rank;

-- Q19: Running total of salary cost per department
SELECT
    e.department,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    s.base_salary,
    SUM(s.base_salary) OVER (
        PARTITION BY e.department
        ORDER BY s.base_salary DESC
    ) AS running_total
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
ORDER BY e.department, s.base_salary DESC;

-- Q20: CTE — Flag employees below their department avg performance
WITH dept_avg AS (
    SELECT e.department, AVG(p.goals_met_pct) AS dept_avg_goals
    FROM employees e
    JOIN performance p ON e.emp_id = p.emp_id
    GROUP BY e.department
)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department,
    p.goals_met_pct                        AS individual_goals_met,
    ROUND(d.dept_avg_goals, 1)             AS dept_avg_goals,
    ROUND(p.goals_met_pct - d.dept_avg_goals, 1) AS gap
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
JOIN dept_avg   d ON e.department = d.department
WHERE p.goals_met_pct < d.dept_avg_goals
ORDER BY gap ASC;

-- Q21: CTE — Total compensation budget by department
WITH comp AS (
    SELECT e.department, e.emp_id,
           (s.base_salary + s.bonus) AS total_comp
    FROM employees e
    JOIN salaries s ON e.emp_id = s.emp_id
)
SELECT
    department,
    COUNT(emp_id)             AS headcount,
    ROUND(SUM(total_comp), 0) AS total_comp_budget,
    ROUND(AVG(total_comp), 0) AS avg_total_comp,
    ROUND(SUM(total_comp) * 100.0 /
          SUM(SUM(total_comp)) OVER(), 1) AS pct_of_company_budget
FROM comp
GROUP BY department
ORDER BY total_comp_budget DESC;

-- Q22: Tenure loyalty — employees with 5+ years
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    department, job_title, hire_date,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS tenure_years,
    status
FROM employees
WHERE TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) >= 5
ORDER BY tenure_years DESC;

-- Q23: Subquery — Departments with above-average salary
SELECT
    e.department,
    ROUND(AVG(s.base_salary), 0) AS avg_dept_salary
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY e.department
HAVING AVG(s.base_salary) > (SELECT AVG(base_salary) FROM salaries)
ORDER BY avg_dept_salary DESC;

-- Q24: Executive summary — headcount, attrition, salary, performance
SELECT
    e.department,
    COUNT(DISTINCT e.emp_id)                                      AS total_headcount,
    SUM(CASE WHEN e.status = 'Active'     THEN 1 ELSE 0 END)     AS active,
    SUM(CASE WHEN e.status = 'Resigned'   THEN 1 ELSE 0 END)     AS `resigned`,
    SUM(CASE WHEN e.status = 'Terminated' THEN 1 ELSE 0 END)     AS `terminated`,
    SUM(CASE WHEN e.status = 'Retired'    THEN 1 ELSE 0 END)     AS `retired`,
    ROUND(SUM(CASE WHEN e.status != 'Active' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 1)                                  AS attrition_rate_pct,
    ROUND(AVG(s.base_salary), 0)                                  AS avg_salary,
    ROUND(AVG(p.goals_met_pct), 1)                                AS avg_performance
FROM employees e
LEFT JOIN salaries    s ON e.emp_id = s.emp_id
LEFT JOIN performance p ON e.emp_id = p.emp_id
GROUP BY e.department
ORDER BY total_headcount DESC;

