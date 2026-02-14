/* what skills are required for the top paying data scientist job
- use the top 10 data scientist jobfrom the forst query 
- add the specific skills required for this roles
- why ? it help jobseeker understand which skill to develop that align with top salary;
*/

with top_paying_job as (
    select
        job_id,
        job_title, 
        salary_year_avg,
        job_posted_date,
        company_dim.name as company_name
    from job_postings_fact
    left join company_dim on company_dim.company_id = job_postings_fact.company_id
    where 
        job_title like '%Data Scientist%' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    limit 10
)

select 
    top_paying_job.*,
    skills_dim.skills
from top_paying_job
INNER JOIN skills_job_dim on top_paying_job.job_id = skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
order by 
    salary_year_avg DESC

/* Here is the breakdown of the most demanding skills in data science for posting
jobs in 2023 

- Sql is leading with a bold count of 7
- Python follows closely with a bold count of 6
- JAVA is also sought after with a count of 5
- Tableau is sought out to, with a count of 4

[
  {
    "job_id": 40145,
    "job_title": "Staff Data Scientist/Quant Researcher",
    "salary_year_avg": "550000.0",
    "job_posted_date": "2023-08-16 16:05:16",
    "company_name": "Selby Jennings",
    "skills": "sql"
  },
  {
    "job_id": 40145,
    "job_title": "Staff Data Scientist/Quant Researcher",
    "salary_year_avg": "550000.0",
    "job_posted_date": "2023-08-16 16:05:16",
    "company_name": "Selby Jennings",
    "skills": "python"
  },
  {
    "job_id": 1714768,
    "job_title": "Staff Data Scientist - Business Analytics",
    "salary_year_avg": "525000.0",
    "job_posted_date": "2023-09-01 19:24:02",
    "company_name": "Selby Jennings",
    "skills": "sql"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "sql"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "python"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "java"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "c++"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "cassandra"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "spark"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "hadoop"
  },
  {
    "job_id": 627602,
    "job_title": "Senior Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-08-30 10:06:34",
    "company_name": "Algo Capital Group",
    "skills": "tableau"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "sql"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "python"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "java"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "cassandra"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "spark"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "hadoop"
  },
  {
    "job_id": 1131472,
    "job_title": "Data Scientist",
    "salary_year_avg": "375000.0",
    "job_posted_date": "2023-07-31 14:05:21",
    "company_name": "Algo Capital Group",
    "skills": "tableau"
  },
  {
    "job_id": 226011,
    "job_title": "Distinguished Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-08-06 11:00:43",
    "company_name": "Walmart",
    "skills": "scala"
  },
  {
    "job_id": 226011,
    "job_title": "Distinguished Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-08-06 11:00:43",
    "company_name": "Walmart",
    "skills": "java"
  },
  {
    "job_id": 226011,
    "job_title": "Distinguished Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-08-06 11:00:43",
    "company_name": "Walmart",
    "skills": "spark"
  },
  {
    "job_id": 226011,
    "job_title": "Distinguished Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-08-06 11:00:43",
    "company_name": "Walmart",
    "skills": "tensorflow"
  },
  {
    "job_id": 226011,
    "job_title": "Distinguished Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-08-06 11:00:43",
    "company_name": "Walmart",
    "skills": "pytorch"
  },
  {
    "job_id": 226011,
    "job_title": "Distinguished Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-08-06 11:00:43",
    "company_name": "Walmart",
    "skills": "kubernetes"
  },
  {
    "job_id": 38905,
    "job_title": "Principal Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-11-24 14:08:44",
    "company_name": "Storm5",
    "skills": "sql"
  },
  {
    "job_id": 38905,
    "job_title": "Principal Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-11-24 14:08:44",
    "company_name": "Storm5",
    "skills": "python"
  },
  {
    "job_id": 38905,
    "job_title": "Principal Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-11-24 14:08:44",
    "company_name": "Storm5",
    "skills": "java"
  },
  {
    "job_id": 38905,
    "job_title": "Principal Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-11-24 14:08:44",
    "company_name": "Storm5",
    "skills": "c"
  },
  {
    "job_id": 38905,
    "job_title": "Principal Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-11-24 14:08:44",
    "company_name": "Storm5",
    "skills": "aws"
  },
  {
    "job_id": 38905,
    "job_title": "Principal Data Scientist",
    "salary_year_avg": "300000.0",
    "job_posted_date": "2023-11-24 14:08:44",
    "company_name": "Storm5",
    "skills": "gcp"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "sql"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "python"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "nosql"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "r"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "sas"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "matlab"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "azure"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "databricks"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "aws"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "redshift"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "oracle"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "snowflake"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "spark"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "tableau"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "sas"
  },
  {
    "job_id": 178888,
    "job_title": "Pre-Sales Data Scientist, Financial Services",
    "salary_year_avg": "288000.0",
    "job_posted_date": "2023-08-26 09:55:56",
    "company_name": "Teradata",
    "skills": "qlik"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "sql"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "python"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "java"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "cassandra"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "aws"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "spark"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "airflow"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "hadoop"
  },
  {
    "job_id": 158782,
    "job_title": "Data Scientist",
    "salary_year_avg": "275000.0",
    "job_posted_date": "2023-07-04 10:41:31",
    "company_name": "Algo Capital Group",
    "skills": "tableau"
  }
]*/