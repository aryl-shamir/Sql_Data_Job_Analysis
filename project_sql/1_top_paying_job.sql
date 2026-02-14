/*
 what are the top paying data scientist job ?
 - Identify the 10 top 10 highest paying data scientist role that are available remotely
 - Focuses on job posting with specified salary
 - */

select
    job_id,
    job_title, 
    job_location, 
    job_schedule_type,
    AVG(salary_year_avg) AS avg_salary,
    job_posted_date,
    company_dim.name as company_name
from job_postings_fact
left join company_dim on company_dim.company_id = job_postings_fact.company_id
where 
    job_title like '%Data Scientist%' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
group by 
    job_postings_fact.job_title
ORDER BY
    salary_year_avg DESC
limit 10