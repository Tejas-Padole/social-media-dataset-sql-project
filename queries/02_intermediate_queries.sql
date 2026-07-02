#Intermediate Level:
#Q. 8.  Find average daily usage hours per platform
SELECT Most_Used_Platform,
ROUND(AVG(Avg_Daily_Usage_Hours), 2) AS avg_usage_hours
FROM social_media
GROUP BY Most_Used_Platform
ORDER BY avg_usage_hours DESC;

#Q. 9. Find the most used platform overall (highest student count)
SELECT Most_Used_Platform, COUNT(*) AS total_students
FROM social_media
GROUP BY Most_Used_Platform
ORDER BY total_students DESC
Limit 1;

#Q. 10. Compare average mental health score by overall impact (Positive/Neutral/Negative)
SELECT Overall_Impact, COUNT(*) AS total_students, ROUND(AVG(Mental_Health_Score), 2) AS Avg_Mental_Health
FROM social_media
GROUP BY Overall_Impact
ORDER BY avg_mental_health DESC;

#Q. 11. Find countries where average usage hours is above overall average (subquery)
SELECT Country, ROUND(AVG(Avg_Daily_Usage_Hours), 2) AS avg_usage_hours
FROM social_media
GROUP BY Country
HAVING AVG(Avg_Daily_Usage_Hours) > (SELECT ROUND(AVG(Avg_Daily_Usage_Hours), 2) FROM social_media)
ORDER BY avg_usage_hours DESC;

#Q. 12. Find top 5 students with highest usage hours
SELECT Student_ID, Age, Gender, Most_Used_Platform, Mental_Health_Score, Overall_Impact
FROM social_media
ORDER BY Avg_Daily_Usage_Hours DESC
LIMIT 5;

#Q. 13. Find average sleep hours per academic level — who sleeps least?
SELECT Academic_Level, COUNT(*) AS total_Students,
ROUND(AVG(Sleep_Hours_Per_Night), 2) AS avg_sleep_hours
FROM social_media
GROUP BY Academic_Level
ORDER BY avg_sleep_hours ASC;

#Q. 14. Compare heavy users vs non heavy users — avg mental health score, sleep, wellbeing.
SELECT
	Is_Heavy_User,
    COUNT(*) AS num_students,
    ROUND(AVG(Mental_Health_Score),2) AS avg_mental_health,
    ROUND(AVG(Sleep_Hours_Per_Night),2) AS avg_sleep_hours,
    ROUND(AVG(Wellbeing_Index),2) AS avg_wellbeing
FROM social_media
GROUP BY Is_Heavy_User;

#Q. 15. Rank students within each platform by mental health score using window functions
SELECT
	Student_ID,
    Most_Used_Platform,
    Mental_Health_Score,
    RANK() OVER (PARTITION BY Most_Used_Platform ORDER BY Mental_Health_Score DESC) AS rank_in_platform
FROM social_media
ORDER BY Most_Used_Platform, rank_in_platform;


#Q. 16. Find which platform has the most students with negative impact.
SELECT
	Most_Used_Platform,
    COUNT(*) AS negative_impact_count
FROM social_media
WHERE Overall_Impact = 'Negative'
GROUP BY Most_Used_Platform
ORDER BY negative_impact_count DESC
LIMIT 1;

#Q. 17. Show running total of students by age.
SELECT
	Age,
    COUNT(*) AS num_students,
    SUM(COUNT(*)) OVER (ORDER BY Age) AS running_total
FROM social_media
GROUP BY Age
ORDER BY Age;

#Q. 18. Create a view with usage category — Light / Moderate / Heavy using CASE.
CREATE VIEW usage_category_view AS
SELECT *,
	CASE
		WHEN Avg_Daily_Usage_Hours < 2 THEN 'Light'
        WHEN Avg_Daily_Usage_Hours BETWEEN 2 AND 5 THEN 'Moderate'
        ELSE 'Heavy'
	END AS Usage_Category
FROM social_media;

SELECT * FROM usage_category_view;