CREATE DATABASE social_media_impact;
USE social_media_impact;

CREATE TABLE social_media (
    Student_ID                  INT,
    Age                         INT,
    Gender                      VARCHAR(10),
    Academic_Level              VARCHAR(20),
    Country                     VARCHAR(50),
    Avg_Daily_Usage_Hours       DECIMAL(4,1),
    Most_Used_Platform          VARCHAR(20),
    Affects_Academic_Performance VARCHAR(5),
    Sleep_Hours_Per_Night       DECIMAL(4,1),
    Mental_Health_Score         DECIMAL(4,1),
    Overall_Impact              VARCHAR(10),
    Age_Group                   VARCHAR(15),
    Usage_to_Sleep_Ratio        DECIMAL(5,2),
    Wellbeing_Index             DECIMAL(5,2),
    Is_Heavy_User               VARCHAR(5),
    Sleep_Deficit               VARCHAR(5)
);

SELECT COUNT(*) FROM social_media;

SELECT * FROM social_media LIMIT 10;


#Beginner level:
#Q. 1. Show all students who use social media more than 6 hours a day
SELECT Student_ID, Age, Gender, Most_Used_Platform, Avg_Daily_Usage_Hours
FROM social_media
WHERE Avg_Daily_Usage_Hours > 6
ORDER BY Avg_Daily_Usage_Hours DESC;

#Q. 2. List all distinct social media platforms used by students
SELECT distinct Most_Used_Platform
From social_media
ORDER BY Most_Used_Platform ASC;

#Q. 3. Find all students where social media negatively affects academic performance
SELECT Student_ID, Age, Gender,
       Most_Used_Platform,
       Avg_Daily_Usage_Hours,
       Affects_Academic_Performance,
       Overall_Impact
FROM social_media
WHERE Affects_Academic_Performance = 'Yes'
AND Overall_Impact = 'Negative';

#Q. 4. Count total number of students per academic level
SELECT Academic_Level, COUNT(*) AS total_students
FROM social_media
GROUP BY Academic_Level
ORDER BY total_students DESC;

#Q. 5. Find all female students with mental health score below 5
SELECT Student_ID, Age, Gender, Mental_Health_Score
FROM social_media
WHERE Gender = 'Female' AND Mental_Health_Score < 5
ORDER BY Mental_Health_Score ASC;

#Q. 6. Show all students from a specific country (e.g. USA) ordered by usage hours
SELECT Student_ID, Age, Gender,
       Country,
       Most_Used_Platform,
       Avg_Daily_Usage_Hours,
       Mental_Health_Score,
       Overall_Impact
FROM social_media
WHERE Country = 'USA'
ORDER BY Avg_Daily_Usage_Hours DESC;

#Q. 7. Find students who have sleep deficit and are heavy users
SELECT Student_ID, Age, Gender,
       Most_Used_Platform,
       Avg_Daily_Usage_Hours,
       Sleep_Hours_Per_Night,
       Is_Heavy_User,
       Sleep_Deficit
FROM social_media
WHERE Sleep_Deficit = 'Yes' AND Is_Heavy_User = 'Yes'
ORDER BY Avg_Daily_Usage_Hours DESC;



