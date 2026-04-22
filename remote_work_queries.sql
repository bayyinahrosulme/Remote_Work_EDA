SELECT COUNT(*) FROM remote_work;
SELECT * FROM remote_work LIMIT 10;



-- Q1: Average productivity score by work location
SELECT 
    "Work_Location",
    ROUND(AVG("Productivity_Score"::numeric), 2) AS avg_productivity
FROM remote_work
GROUP BY "Work_Location"
ORDER BY avg_productivity DESC;



-- Q2: Average stress score by job role for remote workers only
SELECT 
    "Job_Role",
    ROUND(AVG("Stress_Score"::numeric), 2) AS avg_stress
FROM remote_work
WHERE "Work_Location" = 'Remote'
GROUP BY "Job_Role"
ORDER BY avg_stress DESC;



-- Q3: Average productivity score by years of experience for remote workers
SELECT 
    "Years_of_Experience",
    ROUND(AVG("Productivity_Score"::numeric), 2) AS avg_productivity,
    COUNT(*) AS employee_count
FROM remote_work
WHERE "Work_Location" = 'Remote'
GROUP BY "Years_of_Experience"
ORDER BY "Years_of_Experience" ASC;


-- Q4: Employee distribution by work location and company size
SELECT 
    "Work_Location",
    "Company_Support_for_Remote_Work",
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY "Work_Location"), 2) AS pct_of_location
FROM remote_work
GROUP BY "Work_Location", "Company_Support_for_Remote_Work"
ORDER BY "Work_Location", "Company_Support_for_Remote_Work";


-- Q5: Average hours worked per week by work location
SELECT 
    "Work_Location",
    ROUND(AVG("Hours_Worked_Per_Week"::numeric), 2) AS avg_hours,
    MIN("Hours_Worked_Per_Week") AS min_hours,
    MAX("Hours_Worked_Per_Week") AS max_hours,
    COUNT(*) AS employee_count
FROM remote_work
GROUP BY "Work_Location"
ORDER BY avg_hours DESC;



SELECT * FROM remote_work;
