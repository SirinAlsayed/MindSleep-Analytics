-- ============================================================
-- MindSleep Analytics
-- SQL Analysis
-- ============================================================


-- ============================================================
-- Query 1:
-- Number of participants in each daily social-media
-- usage group
-- ============================================================

SELECT 
    daily_usage,
    COUNT(*) AS participants
FROM social_media
GROUP BY daily_usage
ORDER BY participants DESC;


-- ============================================================
-- Query 2:
-- Percentage of participants with high sleep-issue scores
-- High sleep issues = sleep_issues >= 4
-- ============================================================

SELECT 
    daily_usage,
    COUNT(*) AS participants,
    ROUND(
        100.0 * SUM(
            CASE 
                WHEN sleep_issues >= 4 THEN 1 
                ELSE 0 
            END
        ) / COUNT(*),
        2
    ) AS high_sleep_issue_percentage
FROM social_media
GROUP BY daily_usage
ORDER BY high_sleep_issue_percentage DESC;


-- ============================================================
-- Query 3:
-- Compare average health indicators by occupation status
-- ============================================================

SELECT 
    occupation_status,
    COUNT(*) AS participants,
    ROUND(AVG(sleep_issues), 2) AS avg_sleep_issues,
    ROUND(AVG(depression_level), 2) AS avg_depression,
    ROUND(AVG(worry_level), 2) AS avg_worry
FROM social_media
GROUP BY occupation_status
ORDER BY avg_sleep_issues DESC;

-- ============================================================
-- Query 4:
-- Compare average health indicators by daily usage
-- ============================================================

SELECT 
    daily_usage,
    COUNT(*) AS participants,
    ROUND(AVG(sleep_issues), 2) AS avg_sleep_issues,
    ROUND(AVG(depression_level), 2) AS avg_depression,
    ROUND(AVG(worry_level), 2) AS avg_worry,
    ROUND(AVG(distraction_level), 2) AS avg_distraction,
    ROUND(AVG(concentration_difficulty), 2) 
        AS avg_concentration_difficulty
FROM social_media
GROUP BY daily_usage
ORDER BY
    CASE daily_usage
        WHEN 'Less than an Hour' THEN 1
        WHEN 'Between 1 and 2 hours' THEN 2
        WHEN 'Between 2 and 3 hours' THEN 3
        WHEN 'Between 3 and 4 hours' THEN 4
        WHEN 'Between 4 and 5 hours' THEN 5
        WHEN 'More than 5 hours' THEN 6
    DESC;
-- ============================================================
-- query 5:
-- Compare average health indicators by gender
-- ============================================================
SELECT 
    gender,
    COUNT(*) AS participants,
    ROUND(AVG(sleep_issues), 2) AS avg_sleep_issues,
    ROUND(AVG(depression_level), 2) AS avg_depression,
    ROUND(AVG(worry_level), 2) AS avg_worry
FROM social_media
GROUP BY gender
ORDER BY participants END;