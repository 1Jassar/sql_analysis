select * from students_social_media_addiction

/*Q1 does the academic level affect the avg daily usage hours */
SELECT
    academic_level,
    round(AVG(avg_daily_usage_hours)::Numeric,2)
FROM students_social_media_addiction
group by academic_level 

/* Q2 does having a relationship effect the academic performance */

select
relationship_status,
count(*) as total_students,
round(100.0 * sum(case when affects_academic_performance = 'Yes' then 1 else 0 end) / count(*),2) as academic_affected_percentage
from students_social_media_addiction
group by relationship_status;

/* Q3 what is the most used platform that have the highest avg addicted_score */

select 
most_used_platform, 
round(avg(addicted_score),3) as average_addicted_score
from students_social_media_addiction
group by most_used_platform
order by avg(addicted_score) desc;



/* Q4 Does most_used_platform affect sleep_hours_per_night ? */

select
most_used_platform,
count(*) as total_users,
round(avg(sleep_hours_per_night)::Numeric,2) as avg_sleep
from students_social_media_addiction
group by most_used_platform
order by avg(sleep_hours_per_night) desc


/* Q5 Does gender affect conflicts_over_social_media? */


select
gender,
count(*) as total_students,
round(avg(conflicts_over_social_media),2) as avg_conflict
from students_social_media_addiction
group by gender
ORDER BY avg_conflict DESC;

/* Q6 Does avg_daily_usage_hours impact the mental_health_score? */


select
round(avg_daily_usage_hours) as daily_hours,
count(*) as total_students,
round(avg(mental_health_score),2) as avg_mental_health
from students_social_media_addiction
group by  daily_hours
order by daily_hours;

/* Q7 What is the demographic profile (Age + Gender + Platform) of the top 10% most addicted users? */
with top_addiction as (
	select
	age,
	gender,
	most_used_platform,
	addicted_score,
	ntile(10) over (order by addicted_score desc) as decile
	from students_social_media_addiction
	)
select gender,
most_used_platform,
round(avg(age),1) as avg_age,
count(*) as total_students
from top_addiction
where decile = 1
group by gender, most_used_platform
order by total_students desc;

/* Q8 Do students who sleep less than 6 hours report a higher rate of negative academic impact 
compared to those who sleep 8+ hours? */

select 
case when sleep_hours_per_night < 6 then 'low sleep'
when sleep_hours_per_night >= 8 then 'good sleep'
else 'normal sleep'
end as sleep_category,
count(*) as total_students,
round(100.0 * sum(case when affects_academic_performance ='Yes' then 1 else 0 end) / count(*),2) as negative_performance_impact_percentage
from students_social_media_addiction
group by sleep_category
ORDER BY negative_performance_impact_percentage DESC;





