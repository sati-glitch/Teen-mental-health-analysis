-- Social Media Impact on Teen Mental Health - SQL Analysis Scripts

-- 1. Summary Overview Metrics (KPI Cards Verification)
SELECT 
    COUNT(student_id) AS Total_Teens,                -- Expected: 1,200
    ROUND(AVG(stress_level), 2) AS Avg_Stress,        -- Expected: 5.45
    ROUND(AVG(sleep_hours), 2) AS Avg_Sleep,          -- Expected: 6.45
    ROUND(AVG(gpa), 2) AS Avg_GPA                     -- Expected: 2.99
FROM teen_health_data;

-- 2. Platform Market Share Breakdown
SELECT 
    platform_usage,
    COUNT(student_id) AS User_Count,
    ROUND((COUNT(student_id) * 100.0) / (SELECT COUNT(*) FROM teen_health_data), 2) AS Market_Share_Pct
FROM teen_health_data
GROUP BY platform_usage
ORDER BY User_Count DESC;

-- 3. Impact of Addiction Level on GPA and Stress
SELECT 
    addiction_level,
    ROUND(AVG(gpa), 2) AS Avg_GPA,
    ROUND(AVG(stress_level), 2) AS Avg_Stress
FROM teen_health_data
GROUP BY addiction_level
ORDER BY addiction_level ASC;

-- 4. Social Media Usage Hours vs. Sleep Duration Correlation
SELECT 
    FLOOR(social_media_usage_hours) AS Social_Media_Hours,
    ROUND(AVG(sleep_hours), 2) AS Avg_Sleep_Duration,
    ROUND(AVG(stress_level), 2) AS Avg_Stress_Level
FROM teen_health_data
GROUP BY FLOOR(social_media_usage_hours)
ORDER BY Social_Media_Hours ASC;
