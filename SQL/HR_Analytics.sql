CREATE DATABASE HR_Analytics;

USE HR_Analytics;

CREATE TABLE hr_data (
  # demographics
  employee_id INT, 
    age INT,
    gender VARCHAR(10),
    marital_status VARCHAR(20),
# Drivers
    department VARCHAR(50),  
    job_role VARCHAR(50),
    job_level INT,
    overtime VARCHAR(10),
#income factors
    monthly_income INT,  
    percent_salary_hike INT,
    stock_option_level INT,
# Experience
    years_at_company INT,
    total_working_years INT,
    num_companies_worked INT,
# Education Levels
    education INT,
    education_field VARCHAR(50),
# Performance
    performance_rating INT,
# Target
    attrition VARCHAR(10)
);

# DATA VALIDATION
# Reading the data
SELECT * FROM hr_data LIMIT 10;

# Checking total counts to confirm full data is loaded
SELECT COUNT(*) AS total_counts FROM hr_data;

# Checking null values
SELECT 
    SUM(CASE WHEN employee_id IS NULL THEN 1 ELSE 0 END) AS null_employee_id,
    SUM(CASE WHEN monthly_income IS NULL THEN 1 ELSE 0 END) AS null_income,
    SUM(CASE WHEN attrition IS NULL THEN 1 ELSE 0 END) AS null_attrition,
    SUM(CASE WHEN years_at_company IS NULL THEN 1 ELSE 0 END) AS null_years_at_company
FROM hr_data;

# Checking distinct values  - No messy values found
SELECT DISTINCT attrition FROM hr_data;
SELECT DISTINCT gender FROM hr_data;
SELECT DISTINCT overtime FROM hr_data;
SELECT DISTINCT marital_status from hr_data;

# CORE ANALYSIS

# Overall attrition rate
SELECT 
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data;

# Attrition by Department
SELECT 
    department,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY department
ORDER BY attrition_rate DESC;

# Attrition by Income Group

SELECT 
    CASE 
        WHEN monthly_income < 3000 THEN 'Low'
        WHEN monthly_income BETWEEN 3000 AND 7000 THEN 'Medium'
        ELSE 'High'
    END AS income_group,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY income_group
ORDER BY attrition_rate DESC;

# Attrition by Overtime
SELECT 
    overtime,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY overtime;

# Attrition by tenure
SELECT 
    CASE 
        WHEN years_at_company < 2 THEN '0-2 Years'
        WHEN years_at_company BETWEEN 2 AND 5 THEN '2-5 Years'
        ELSE '5+ Years'
    END AS tenure_group,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY tenure_group;

select MAX(percent_salary_hike)
FROM hr_data;
# Attrition on salary hike

# Checking max and min Salary hike
select 
	MAX(percent_salary_hike) max_hike,
	MIN(percent_salary_hike) min_hike
FROM hr_data;

SELECT 
    CASE 
        WHEN percent_salary_hike < 12 THEN 'Low Hike'
        WHEN percent_salary_hike BETWEEN 12 AND 20 THEN 'Medium Hike'
        ELSE 'High Hike'
    END AS hike_group,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY hike_group;

# Attrition by number of companies worked
SELECT 
    num_companies_worked,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY num_companies_worked
ORDER BY num_companies_worked;

# Attrition by education
SELECT 
    education,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(
        COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY education
ORDER BY attrition_rate DESC;

# Attrition by stock option level
SELECT 
    stock_option_level,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY stock_option_level
ORDER BY stock_option_level;

# Attrition by total working years
SELECT 
    CASE 
        WHEN total_working_years < 5 THEN '0-5 Years'
        WHEN total_working_years BETWEEN 5 AND 10 THEN '5-10 Years'
        WHEN total_working_years BETWEEN 10 AND 20 THEN '10-20 Years'
        WHEN total_working_years BETWEEN 20 AND 30 THEN '20-30 Years'
        ELSE '30+ Years'
    END AS total_years,
    COUNT(*) AS total,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition,
    ROUND(COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_data
GROUP BY total_years;