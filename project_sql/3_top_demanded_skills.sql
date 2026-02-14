/* what are the most in demand skills for data scientist. 
why? it provides insight for the most in demand skill for job seeker. */

select 
    skills_dim.skills,
    count(*) as skills_count
from job_postings_fact
INNER join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
where 
    job_title_short like '%Data Scientist%' AND
    salary_year_avg is not NULL AND
    job_work_from_home = True
group by
    skills_dim.skills
order by 
    skills_count DESC
limit 5 