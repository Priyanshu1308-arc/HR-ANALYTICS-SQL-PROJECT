USE HR_ANALYTICS
SELECT * FROM HR_ANALYTICS
-- Find the total number of employees.
SELECT COUNT(*)AS TOTAL_EMPLOYEES
FROM HR_ANALYTICS
-- Find the number of employees who left the company (Attrition = 'Yes').
SELECT COUNT(*)AS EMPLOYEES_LEFT
FROM HR_ANALYTICS
WHERE ATTRITION='YES'
-- Show average monthly income by department.
SELECT COUNT(*)AS EMPLOYEES_STAYED
FROM HR_ANALYTICS
WHERE ATTRITION='NO'
-- List distinct departments.
SELECT DISTINCT DEPARTMENT
FROM HR_ANALYTICS
-- Count of employees by department.
SELECT DEPARTMENT, COUNT(*)AS EMPLOYEE_COUNT
FROM HR_ANALYTICS
GROUP BY DEPARTMENT
-- Count of employees by gender.
SELECT GENDER, COUNT(*)AS COUNT_BY_GENDER
FROM HR_ANALYTICS
GROUP BY GENDER
-- Show top 10 employees (by Emp_ID) with monthly income and job role.
SELECT Emp_ID,JOB_ROLE,MONTHLY_INCOME
FROM HR_ANALYTICS
ORDER BY Emp_ID
LIMIT 10;
-- Employees in Age_Group '18-25'.
SELECT*
FROM hr_analytics
WHERE AGE_GROUP='18-25';
-- Employees with Over_Time = 'Yes'.
SELECT Emp_ID, Job_Role, Monthly_Income, Over_Time
FROM HR_Analytics
WHERE Over_Time = 'Yes';
-- Min, max and avg age.
SELECT MIN(Age) AS Min_Age, MAX(Age) AS Max_Age, AVG(Age) AS Avg_Age
FROM HR_Analytics;
-- Number of employees by Age_Group.
SELECT Age_Group, COUNT(*) AS Count_By_Age_Group
FROM HR_Analytics
GROUP BY Age_Group;
-- Employees with Monthly_Income greater than 10,000.
SELECT Emp_ID, Monthly_Income, Job_Role
FROM HR_Analytics
WHERE Monthly_Income > 10000;
-- Count of employees by Education level.
SELECT Education, COUNT(*) AS Count_By_Education
FROM HR_Analytics
GROUP BY Education;
-- Employees with Job_Satisfaction = 1 (lowest).
SELECT Emp_ID, Job_Role, Job_Satisfaction
FROM HR_Analytics
WHERE Job_Satisfaction = 1;
-- Employees living more than 20 km from office.
SELECT Emp_ID, Distance_From_Home
FROM HR_Analytics
WHERE Distance_From_Home > 20;
-- Count employees by Business_Travel type.
SELECT Business_Travel, COUNT(*) AS Count
FROM HR_Analytics
GROUP BY Business_Travel;
-- Show employees with more than 3 total working years.
SELECT Emp_ID, Tota_lWorking_Years
FROM HR_Analytics
WHERE Tota_lWorking_Years > 3;
-- Employees who have Num_Companies_Worked = 0 (first job).
SELECT Emp_ID, Num_Companies_Worked
FROM HR_Analytics
WHERE Num_Companies_Worked = 0;
-- Distinct Job_Role values.
SELECT DISTINCT Job_Role
FROM HR_Analytics;
-- Show employees with Performance_Rating = 4 (highest).
SELECT Emp_ID, Performance_Rating, Job_Role
FROM HR_Analytics
WHERE Performance_Rating = 4;
-- Average Monthly_Income (overall).
SELECT AVG(Monthly_Income) AS Avg_Monthly_Income
FROM HR_Analytics;
-- Average Monthly_Income by Department.
SELECT Department, AVG(Monthly_Income) AS Avg_Income
FROM HR_Analytics
GROUP BY Department;
-- Average Monthly_Income by Job_Level.
SELECT Job_Level, AVG(Monthly_Income) AS Avg_Income
FROM HR_Analytics
GROUP BY Job_Level
ORDER BY Job_Level;
-- Maximum and minimum Monthly_Income by Department.
SELECT Department,
       MAX(Monthly_Income) AS Max_Income,
       MIN(Monthly_Income) AS Min_Income
FROM HR_Analytics
GROUP BY Department;
-- Count of attritions by department.
SELECT Department,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attritions
FROM HR_Analytics
GROUP BY Department;
-- Attrition rate (%) by Department (rounded).
SELECT Department,
       ROUND(100.0 * SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Attrition_Rate_Percent
FROM HR_Analytics
GROUP BY Department;
-- Departments with avg Monthly_Income > 8000.
SELECT Department, AVG(Monthly_Income) AS Avg_Income
FROM HR_Analytics
GROUP BY Department
HAVING AVG(Monthly_Income) > 8000;
-- Average Years_At_Company by Job_Role.
SELECT Job_Role, AVG(Years_At_Company) AS Avg_Years_At_Company
FROM HR_Analytics
GROUP BY Job_Role;
-- Total stock options by Job_Level (sum of Stock_Option_Level).
SELECT Job_Level, SUM(Stock_Option_Level) AS Total_Stock_Options
FROM HR_Analytics
GROUP BY Job_Level;
-- Count employees by Salary_Slab.
SELECT Salary_Slab, COUNT(*) AS Count_By_Slab
FROM HR_Analytics
GROUP BY Salary_Slab
ORDER BY Count_By_Slab DESC;
-- Average Percent_Salary_Hike by Performance_Rating.
SELECT Performance_Rating, AVG(Percent_Salary_Hike) AS Avg_Hike
FROM HR_Analytics
GROUP BY Performance_Rating;
-- Departments with more than 200 employees.
SELECT Department, COUNT(*) AS Dept_Size
FROM HR_Analytics
GROUP BY Department
HAVING COUNT(*) > 200;
-- Average Daily_Rate by Job_Role.
SELECT Job_Role, AVG(Daily_Rate) AS Avg_Daily_Rate
FROM HR_Analytics
GROUP BY Job_Role;
-- Average Training_Times_Last_Year by Attrition.
SELECT Attrition, AVG(Training_Times_Last_Year) AS Avg_Training
FROM HR_Analytics
GROUP BY Attrition;
-- Median-like approximation: Monthly_Income percentile buckets (0-25,25-50,50-75,75-100)
WITH income_rank AS (
  SELECT Emp_ID, Monthly_Income,
         NTILE(4) OVER (ORDER BY Monthly_Income) AS quartile
  FROM HR_Analytics
)
SELECT quartile, COUNT(*) AS cnt, AVG(Monthly_Income) AS avg_income
FROM income_rank
GROUP BY quartile
ORDER BY quartile;
-- Count of employees by Marital_Status and Attrition.
SELECT Marital_Status,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS LEFT_,
       SUM(CASE WHEN Attrition='No' THEN 1 ELSE 0 END) AS Stayed
FROM HR_Analytics
GROUP BY Marital_Status;
-- Departments ranked by average Job_Satisfaction (desc).
SELECT Department, AVG(Job_Satisfaction) AS Avg_Job_Sat
FROM HR_Analytics
GROUP BY Department
ORDER BY Avg_Job_Sat DESC;
-- Count employees who traveled frequently for business.
SELECT COUNT(*) AS Frequent_Travelers
FROM HR_Analytics
WHERE Business_Travel = 'Travel_Frequently';
-- Average Monthly_Income by Age_Group.
SELECT Age_Group, AVG(Monthly_Income) AS Avg_Income
FROM HR_Analytics
GROUP BY Age_Group
ORDER BY Age_Group;
-- Job_Role with highest average Percent_Salary_Hike.
SELECT Job_Role, AVG(Percent_Salary_Hike) AS Avg_Hike
FROM HR_Analytics
GROUP BY Job_Role
ORDER BY Avg_Hike DESC
LIMIT 1;
-- Employee(s) with the maximum Monthly_Income.
SELECT *
FROM HR_Analytics
WHERE Monthly_Income = (SELECT MAX(Monthly_Income) FROM HR_Analytics);
-- Top 5 highest earners.
SELECT*
FROM HR_Analytics
ORDER BY Monthly_Income DESC
LIMIT 5;
-- Employees earning above the department average.
SELECT h.*
FROM HR_Analytics h
WHERE h.Monthly_Income > (
  SELECT AVG(Monthly_Income)
  FROM HR_Analytics
  WHERE Department = h.Department
);
-- For each department, employee with max Monthly_Income (use window function).
SELECT*
FROM (
  SELECT*,
         ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Monthly_Income DESC) AS rn
  FROM HR_Analytics
) t
WHERE rn = 1;
-- Employees who have greater Years_At_Company than the company average.
SELECT*
FROM HR_Analytics
WHERE Years_At_Company > (SELECT AVG(Years_At_Company) FROM HR_Analytics);
-- Count employees per Job_Level who have Over_Time = 'Yes'.
SELECT Job_Level, COUNT(*) AS Overtime_Count
FROM HR_Analytics
WHERE Over_Time = 'Yes'
GROUP BY Job_Level;
-- Employees whose Monthly_Income is in the top 10% (use percentile).
WITH ranked AS (
  SELECT*,
         PERCENT_RANK() OVER (ORDER BY Monthly_Income) AS pr
  FROM HR_Analytics
)
SELECT*
FROM ranked
WHERE pr >= 0.9;
-- Job_Roles with average attrition rate > overall attrition rate.
WITH overall AS (
  SELECT AVG(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS overall_rate
  FROM HR_Analytics
)
SELECT j.Job_Role,
       AVG(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS role_rate
FROM HR_Analytics j, overall
GROUP BY j.Job_Role
HAVING role_rate > overall.overall_rate;
-- Employees who joined at same Years_At_Company as another employee (self-join).
SELECT a.Emp_ID AS Emp1, b.Emp_ID AS Emp2, a.Years_At_Company
FROM HR_Analytics a
JOIN HR_Analytics b ON a.Years_At_Company = b.Years_At_Company
WHERE a.Emp_ID <> b.Emp_ID
LIMIT 50;
-- For each department, count of employees with Performance_Rating < 3.
SELECT Department, SUM(CASE WHEN Performance_Rating < 3 THEN 1 ELSE 0 END) AS Low_Performers
FROM HR_Analytics
GROUP BY Department;
-- Employees whose Num_Companies_Worked is higher than their Job_Level's average.
SELECT Emp_ID, Job_Level, Num_Companies_Worked
FROM HR_Analytics h
WHERE Num_Companies_Worked > (
  SELECT AVG(Num_Companies_Worked)
  FROM HR_Analytics
  WHERE Job_Level = h.Job_Level
);
-- Employees with Monthly_Income between department min and max excluding themselves (correlated subquery).
SELECT Emp_ID, Department, Monthly_Income
FROM HR_Analytics h
WHERE Monthly_Income BETWEEN (
    SELECT MIN(Monthly_Income) FROM HR_Analytics WHERE Department = h.Department
) AND (
    SELECT MAX(Monthly_Income) FROM HR_Analytics WHERE Department = h.Department
);

-- Employees whose Distance_From_Home is above the company average.
SELECT*
FROM HR_Analytics
WHERE Distance_From_Home > (SELECT AVG(Distance_From_Home) FROM HR_Analytics);
-- Employees with same Job_Role and higher training times than average for that role.
SELECT Emp_ID, Job_Role, Training_Times_Last_Year
FROM HR_Analytics h
WHERE Training_Times_Last_Year > (
  SELECT AVG(Training_Times_Last_Year)
  FROM HR_Analytics
  WHERE Job_Role = h.Job_Role
);

-- Department-wise employee who joined most recently (max Years_At_Company = newest).
SELECT Emp_ID, Department, Years_At_Company
FROM (
  SELECT Emp_ID, Department, Years_At_Company,
         ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Years_At_Company ASC) AS rn
  FROM HR_Analytics
) t
WHERE rn = 1;

-- Employees with Percent_Salary_Hike greater than average for their Performance_Rating.
SELECT Emp_ID, Performance_Rating, Percent_Salary_Hike
FROM HR_Analytics h
WHERE Percent_Salary_Hike > (
  SELECT AVG(Percent_Salary_Hike)
  FROM HR_Analytics
  WHERE Performance_Rating = h.Performance_Rating
);
-- Find Job_Role pairs where average Monthly_Income differs by > 20% (cross-compare) — limited sample.
WITH role_avg AS (
  SELECT Job_Role, AVG(Monthly_Income) AS avg_inc
  FROM HR_Analytics
  GROUP BY Job_Role
)
SELECT r1.Job_Role AS Role1, r2.Job_Role AS Role2, r1.avg_inc, r2.avg_inc,
       ROUND(100.0*(r1.avg_inc - r2.avg_inc)/r2.avg_inc,2) AS pct_diff
FROM role_avg r1
JOIN role_avg r2 ON r1.Job_Role <> r2.Job_Role
WHERE ABS(100.0*(r1.avg_inc - r2.avg_inc)/r2.avg_inc) > 20
LIMIT 50;
-- Employees older than average age in their department.
SELECT*
FROM HR_Analytics h
WHERE Age > (
  SELECT AVG(Age) FROM HR_Analytics WHERE Department = h.Department
);
-- Employees who have more TotalWorkingYears than Years_At_Company (logical check).
SELECT Emp_ID, Tota_lWorking_Years, Years_At_Company
FROM HR_Analytics
WHERE Tota_lWorking_Years > Years_At_Company;
-- Count employees who have both Over_Time = 'Yes' and have left (Attrition = 'Yes').
SELECT COUNT(*) AS Overtime_Attrition_Count
FROM HR_Analytics
WHERE Over_Time = 'Yes' AND Attrition = 'Yes';
-- Rank employees within department by Monthly_Income (dense_rank).
SELECT Emp_ID, Department, Monthly_Income,
       DENSE_RANK() OVER (PARTITION BY Department ORDER BY Monthly_Income DESC) AS Dept_Income_Rank
FROM HR_Analytics;
-- 3 highest earners per Department.
SELECT Emp_ID, Department, Monthly_Income
FROM (
  SELECT Emp_ID, Department, Monthly_Income,
         ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Monthly_Income DESC) AS rn
  FROM HR_Analytics
) t
WHERE rn <= 3
ORDER BY Department, rn;
-- Moving average of Monthly_Income ordered by Emp_ID (window).
SELECT Emp_ID, Monthly_Income,
       AVG(Monthly_Income) OVER (ORDER BY Emp_ID ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS MovingAvg_5
FROM HR_Analytics;
-- Z-score approximation for Monthly_Income per company (standardize).
WITH stats AS (
  SELECT AVG(Monthly_Income) AS mu, STDDEV_SAMP(Monthly_Income) AS sigma FROM HR_Analytics
)
SELECT h.Emp_ID, h.Monthly_Income,
       (h.Monthly_Income - s.mu) / NULLIF(s.sigma,0) AS zscore
FROM HR_Analytics h CROSS JOIN stats s;
-- Attrition week: employees sorted by Years_At_Company and Attrition.
SELECT Years_At_Company,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) OVER (ORDER BY Years_At_Company ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Cumulative_Attritions
FROM HR_Analytics
GROUP BY Years_At_Company
ORDER BY Years_At_Company;
-- Cumulative count of attritions ordered by Years_At_Company.
SELECT Years_At_Company,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) OVER (ORDER BY Years_At_Company ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Cumulative_Attritions
FROM HR_Analytics
GROUP BY Years_At_Company
ORDER BY Years_At_Company;
-- Percentile rank of Monthly_Income per employee.
SELECT*,
       PERCENT_RANK() OVER (ORDER BY Monthly_Income) AS income_pct_rank
FROM HR_Analytics;
-- For each department, show top and bottom 3 earners (union).
(
  SELECT 'Top' AS group_flag, Department, Emp_ID, Monthly_Income
  FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Monthly_Income DESC) AS rn
    FROM HR_Analytics
  ) t WHERE rn <= 3
)
UNION ALL
(
  SELECT 'Bottom', Department, Emp_ID, Monthly_Income
  FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Monthly_Income ASC) AS rn
    FROM HR_Analytics
  ) t WHERE rn <= 3
)
ORDER BY Department, group_flag;







































