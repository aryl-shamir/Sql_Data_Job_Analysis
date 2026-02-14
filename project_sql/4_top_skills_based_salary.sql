/* what are the top skills based on salary
- Look at the average salary based associated with each skills 
- Focuses on role with specified salary, regardless of location. 
why? helps toidentify the most financial rewarding skills
*/

select 
    skills_dim.skills,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) as avg_salary
from job_postings_fact
INNER join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
where 
    job_title_short like '%Data Scientist%' AND
    salary_year_avg is not NULL
group by
    skills_dim.skills
order by 
    avg_salary DESC
limit 25