/*  what are the most optimal skill to learn 
- identify skills in high demand and associated with high average salary fro data scientist
- cincentrate on remote job with specified salary
why ? target skills that offer job security and financial benefit offering strategic insgiht for career dev. 
*/

select 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) as demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) as avg_salary
from job_postings_fact 
inner join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
where 
    job_title_short = 'Data Scientist' and
    salary_year_avg is not NULL and
    job_work_from_home = True 
group by
    skills_dim.skill_id
having 
    COUNT(skills_job_dim.job_id) > 10
order by 
    avg_salary DESC,
    demand_count DESC
LIMIT 25

