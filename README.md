# 📱 Social Media Impact on Students — SQL Project
### Beginner to Intermediate MySQL Project

---

## 📌 Project Overview

This project analyzes how social media usage affects students'
academic performance, mental health, and sleep patterns using MySQL.
It covers beginner to intermediate SQL concepts and answers real
business questions using a dataset of 1705 students from around the world.

---

## 📂 Dataset Information

| Detail | Value |
|---|---|
| File Name | Social_media_impact_on_life__1_.csv |
| Total Rows | 1705 |
| Total Columns | 16 |

### Columns:

| Column | Description |
|---|---|
| Student_ID | Unique identifier for each student |
| Age | Student age |
| Gender | Male or Female |
| Academic_Level | High School / Undergraduate / Graduate |
| Country | Country of the student |
| Avg_Daily_Usage_Hours | Average hours per day on social media |
| Most_Used_Platform | Most used social media platform |
| Affects_Academic_Performance | Does social media affect studies? Yes/No |
| Sleep_Hours_Per_Night | Average sleep hours per night |
| Mental_Health_Score | Mental health rating (higher = better) |
| Overall_Impact | Positive / Neutral / Negative |
| Age_Group | Teen / Young Adult / Adult |
| Usage_to_Sleep_Ratio | Usage hours divided by sleep hours |
| Wellbeing_Index | Overall wellbeing score |
| Is_Heavy_User | Heavy social media user? Yes/No |
| Sleep_Deficit | Sleeping less than needed? Yes/No |

---

## 🛠️ Tools Used

- **Database:** MySQL 8.0
- **IDE:** MySQL Workbench
- **Language:** SQL

---

## 📊 SQL Concepts Covered

| Level | Concepts |
|---|---|
| Beginner | SELECT, WHERE, ORDER BY, DISTINCT, LIMIT, AND/OR |
| Intermediate | GROUP BY, HAVING, AVG, COUNT, MAX, MIN, ROUND |
| Advanced Beginner | Subqueries, CASE, LIKE, IN operator |
| Intermediate+ | Window Functions, CTEs, Views, Running Totals |

---

## 📁 Project Structure

```
social-media-sql-project/
│
├── README.md                               ← Project overview
├── Social_media_impact_on_life__1_.csv     ← Dataset
├── social_media_sql_project_poster(1).png  ← Project Poster
└── queries/
    ├── 01_beginner_queries.sql              ← Queries 1 to 7
    └── 02_intermediate_queries.sql          ← Queries 8 onwards
```

---

## ❓ Business Questions Answered

### 🔰 Beginner:
1. Show all students who use social media more than 6 hours a day
2. List all distinct social media platforms used by students
3. Find all students where social media negatively affects academic performance
4. Count total number of students per academic level
5. Find all female students with mental health score below 5
6. Show all students from a specific country ordered by usage hours
7. Find students who have sleep deficit and are heavy users

### 🔶 Intermediate:
8. Find average daily usage hours per platform
9. Find the most used platform overall
10. Compare average mental health score by overall impact
11. Find countries where average usage hours is above overall average
12. Count students by age group and overall impact together
13. Find top 5 students with highest usage hours
14. Find average sleep hours per academic level
15. Compare heavy users vs non heavy users
16. Rank students within each platform by mental health score
17. Show running total of students by age
18. Create a view with usage category using CASE

---

## 🚀 How to Run This Project

**Step 1** — Create database:
```sql
CREATE DATABASE social_media_impact;
USE social_media_impact;
```

**Step 2** — Create table:
```sql
CREATE TABLE social_media (
    Student_ID                   INT,
    Age                          INT,
    Gender                       VARCHAR(10),
    Academic_Level               VARCHAR(20),
    Country                      VARCHAR(50),
    Avg_Daily_Usage_Hours        DECIMAL(4,1),
    Most_Used_Platform           VARCHAR(20),
    Affects_Academic_Performance VARCHAR(5),
    Sleep_Hours_Per_Night        DECIMAL(4,1),
    Mental_Health_Score          DECIMAL(4,1),
    Overall_Impact               VARCHAR(10),
    Age_Group                    VARCHAR(15),
    Usage_to_Sleep_Ratio         DECIMAL(5,2),
    Wellbeing_Index              DECIMAL(5,2),
    Is_Heavy_User                VARCHAR(5),
    Sleep_Deficit                VARCHAR(5)
);
```

**Step 3** — Import CSV using MySQL Workbench Table Data Import Wizard

**Step 4** — Run queries from the `queries/` folder

---

## 💡 Key Learnings

- Filtering data using WHERE with multiple conditions
- Aggregating data using GROUP BY with COUNT, AVG, MAX, MIN
- Using HAVING to filter groups after aggregation
- Writing subqueries to compare against calculated values
- Using Window Functions for ranking and running totals
- Writing clean queries using CTEs (WITH clause)
- Using CASE statements for conditional labeling
- Creating and using Views for reusable queries
- Finding duplicate records in datasets
- Analyzing real world student behavior data

---

## 👤 Author

**Tejas Padole**
Aspiring Data Analyst | SQL Enthusiast

📧 tejaspadole1ed@gmail.com
🔗 [LinkedIn](www.linkedin.com/in/tejas-padole01)
🐙 [GitHub](https://github.com/Tejas-Padole)

---

⭐ If you found this helpful please give it a star!
