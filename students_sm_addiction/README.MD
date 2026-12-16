# Student Social Media Addiction Analysis

## Overview
This project explores the impact of social media usage on students. Using SQL, I analyzed the `students_social_media_addiction` dataset to identify correlations between social media habits and key factors such as academic performance, sleep patterns, mental health, and personal relationships.

## Dashboard

![Student social media addiction dashboard](dashboard.png)

[Download the Power BI file](student_addiction.pbix)

## Key Findings

- **WhatsApp, Snapchat and TikTok** users have the highest average addiction scores (about 7.5).
- **Snapchat and WhatsApp** users sleep the least (5.7 and 5.9 hours on average), while LINE users sleep the most (8.4 hours).
- **Mental health scores drop as daily usage increases**, from 9 among the lightest users to a low of 4.6 at around 7 hours a day.
- **Less sleep goes with a higher academic impact.** Nearly all students sleeping under 6 hours say social media affects their studies, while those sleeping 9+ hours say it doesn't.
- **Conflicts over social media are similar across genders** (2.93 average for females, 2.76 for males).
## How I Got the Answers
The analysis addresses 8 key questions. Below is the logic and methodology used for each SQL query:

### 1. Does academic level affect average daily usage?
* **Goal:** Determine if students at different education levels spend varying amounts of time on social media.
* **Method:** Grouped the data by `academic_level` and calculated the average (`AVG`) of `avg_daily_usage_hours` for each group.

### 2. Does having a relationship affect academic performance?
* **Goal:** Investigate if students in relationships report higher rates of negative academic impact.
* **Method:** Grouped students by `relationship_status`. Used a conditional sum (`CASE WHEN`) to count how many students answered "Yes" to `affects_academic_performance` and divided it by the total count to find the percentage.

### 3. Which platform has the most addicted users?
* **Goal:** Identify which social media app is associated with the highest addiction scores.
* **Method:** Grouped users by `most_used_platform`, calculated the average `addicted_score`, and ordered the results in descending order to highlight the highest scores.

### 4. Does the platform used affect sleep hours?
* **Goal:** Analyze if specific apps are linked to less sleep.
* **Method:** Grouped by `most_used_platform` and calculated the average `sleep_hours_per_night` to compare sleep durations across different apps.

### 5. Does gender affect conflicts over social media?
* **Goal:** Determine if one gender reports more real-life conflicts caused by social media.
* **Method:** Grouped by `gender` and calculated the average score for `conflicts_over_social_media`.

### 6. Do daily usage hours impact mental health scores?
* **Goal:** Analyze the correlation between time spent online and mental well-being.
* **Method:** Grouped students by `avg_daily_usage_hours` (rounded to the nearest whole number) and calculated the average `mental_health_score` for each usage bracket.

### 7. What is the demographic profile of the top 10% most addicted users?
* **Goal:** Profile the age, gender, and preferred platform of the most addicted students.
* **Method:** Used a Common Table Expression (CTE) with the `NTILE(10)` window function to segment the top 10% of users based on `addicted_score`. The final query aggregates this top decile by gender and platform.

### 8. Do students who sleep less report a higher negative academic impact?
* **Goal:** Compare the academic impact on students with low sleep (<6 hours) vs. good sleep (8+ hours).
* **Method:** Used a `CASE` statement to categorize sleep into "low sleep," "normal sleep," and "good sleep." Calculated the percentage of students in each category who reported that social media negatively affects their academics.

## Tools Used
* **SQL (PostgreSQL):** Used for data aggregation, conditional logic, and window functions.
* **Techniques:** `GROUP BY`, `AVG`, `CASE` statements, and `NTILE`.
