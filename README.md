# Introduction
📊 Dive into the data job market! Focusing on data analyst roles, this project explores 💰 top-paying jobs, 🔥 in-demand skills, and 📈 where high demand meets high salary in data analytics. 
🔍 SQL queries? Check them out here: [project_sql_folder](/project_sql/)

# Backgroud
This project was developed as part of my effort to learn and practice SQL for data Science through a hands-on, real-world dataset. Rather than following a purely theoretical approach, I chose to apply SQL concepts to an exploratory analysis focused on data scientist roles.

The goal was not to optimize a job search, but to strengthen my SQL skills by working with realistic labor-market data..

The Data hails from [luke_barouse_course](https://www.lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills.

### The questions I wanted to answer through my SQL queries were:
1. What are the top-paying data scientist jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data scientist ?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

# Tools I Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools:

- **SQL**: The backbone of my analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL**: The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code**: My go-to for database management and executing SQL queries.
- **Git & GitHub**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis 
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data scientist positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
select
    job_id,
    job_title, 
    job_location, 
    job_schedule_type,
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
```
Here's the breakdown of the top data analyst jobs in 2023:

- Wide Salary Range: Top 10 paying data analyst roles span from $275,000 to $550,000, indicating significant salary potential in the field.
- Diverse Employers: Companies like Selby jennings, walmart, and Teradata are among those offering high salaries, showing a broad interest across different industries.
- Job Title Variety: There's a high diversity in job titles, from Staff Data Scientist to pre-sales Data Scientist, Financial Services, reflecting varied roles and specializations within Data Scientist.

![Top paying roles](assets\top10_salary_chart.png)*Bar graph visualizing the salary for the top 10 salaries for data scientist*

### 2. Skills for Top Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

```sql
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
```
Here is the breakdown of the most demanding skills in data science for posting
jobs in 2023 

- Sql is leading with a bold count of 7
- Python follows closely with a bold count of 6
- JAVA is also sought after with a count of 5
- Tableau is sought out to, with a count of 4

![top_demanded_skills](assets\top10_demand_skill.png)*Bar graph visualizing the count of skills for the top 10 paying jobs for data scientist*

### 3. In-Demand Skills for Data Scientist
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.

```sql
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
```

Here's the breakdown of the most demanded skills for data scientists in 2023

- Python and SQL dominate the landscape, highlighting the importance of programming and database management for handling complex datasets.
- R, AWS, and Tableau indicate the growing need for statistical analysis, cloud computing, and data visualization skills in modern data-driven decision making.

| Skill   | Count |
|---------|-------|
| python  | 1046  |
| sql     | 811   |
| r       | 514   |
| aws     | 291   |
| tableau | 272   |
*Table of the demand for the top 5 skills in data analyst job postings*

## 4. Skills Based on Salary
Exploring the average salaries associated with different skills revealed which skills are the highest paying.

```sql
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
```

Here's a breakdown of the results for top paying skills for Data Scientists:

- Specialized Software & Collaboration Tools Lead the Pack: Skills in platforms like Asana, Airtable, RedHat, and RingCentral command the highest salaries, reflecting the value of project management, enterprise software expertise, and collaborative workflow proficiency in modern data teams.

- Programming & Technical Depth Remain Critical: High-paying skills also include languages and frameworks such as Python, Elixir, Lua, Solidity, and Ruby on Rails, showing that deep programming knowledge continues to be a major driver of compensation for data science roles.

- Cloud, Automation & Advanced Analytics Tools Add Premium: Familiarity with tools like Airflow, DynamoDB, Hugging Face, and RShiny indicates that expertise in workflow automation, cloud-based data systems, and advanced analytics libraries significantly enhances earning potential.

| Skill           | Average Salary (USD) |
|-----------------|--------------------|
| asana           | 200284             |
| airtable        | 189600             |
| redhat          | 189500             |
| watson          | 183460             |
| ringcentral     | 182500             |
| neo4j           | 170861             |
| elixir          | 170824             |
| lua             | 170500             |
| solidity        | 166980             |
| ruby on rails   | 166500             |
| objective-c     | 164500             |
| dplyr           | 163111             |
| slack           | 162306             |
| dynamodb        | 160361             |
| notion          | 159177             |
| airflow         | 158922             |
| haskell         | 157500             |
| hugging face    | 156812             |
| zoom            | 155873             |
| rshiny          | 154712             |
| go              | 153973
*Table of the average salary for the top 10 paying skills for data analysts*

### 5. Most Optimal Skills to Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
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
```
| Skill ID | Skill     | Demand Count | Average Salary (USD) |
|----------|-----------|--------------|--------------------|
| 26       | c         | 48           | 164865             |
| 8        | go        | 57           | 164691             |
| 187      | qlik      | 15           | 164485             |
| 185      | looker    | 57           | 158715             |
| 96       | airflow   | 23           | 157414             |
| 77       | bigquery  | 36           | 157142             |
| 3        | scala     | 56           | 156702             |
| 81       | gcp       | 59           | 155811             |
| 80       | snowflake | 72           | 152687             |
| 101      | pytorch   | 115          | 152603             |
*Table of the most optimal skills for data scientist sorted by salary*

Here's a breakdown of the most optimal skills for Data Scientists in 2023:

- High-Paying Programming & Technical Skills: Languages like C, Go, and Scala lead in average salaries ($164k–$156k), showing that specialized programming expertise continues to command a premium in data science roles.

- Data & Analytics Platforms: Tools such as Qlik, Looker, Airflow, BigQuery, and Snowflake are in demand with salaries ranging from $152k to $164k, reflecting the critical value of data integration, workflow automation, and cloud-based analytics capabilities.

- Machine Learning & AI Libraries: Skills in PyTorch, TensorFlow, and Spark demonstrate the strong market demand for machine learning and distributed data processing proficiency, emphasizing the importance of building predictive models and handling large-scale datasets efficiently.
# What I learned 
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

- 🧩 Complex Query Crafting: Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.
- 📊 Data Aggregation: Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG() into my data-summarizing sidekicks.
- 💡 Analytical Wizardry: Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.

# Conclusion
### Insights

From the analysis, several general insights emerged:

Top-Paying Data Scientist Jobs: The highest-paying jobs for data scientists, including those open to remote work, show a wide salary range, with top salaries reaching around $200,000 for specialized skills.

Skills Driving Top Salaries: Advanced proficiency in languages like C, Go, and Python, as well as tools like Qlik, Looker, and Airflow, is strongly associated with higher salaries, indicating the value of both programming expertise and specialized platforms.

Most In-Demand Skills: Python, AWS, and Tableau dominate demand counts, emphasizing the importance of core programming, cloud computing, and data visualization skills in the current job market.

Skills with Higher Salaries: Niche and technical skills such as PyTorch, Snowflake, and Spark command premium salaries, highlighting that expertise in machine learning, distributed processing, and cloud data infrastructure is highly rewarded.

Optimal Skills for Market Value: Python and cloud/analytics platforms like AWS, BigQuery, and Snowflake combine high demand with above-average salaries, positioning them as essential skills for data scientists aiming to maximize career growth and market value.

### Closing Thoughts

This project not only reinforced my SQL and data manipulation skills but also provided concrete insights into the data scientist job market. The findings can guide skill development and career planning: aspiring data scientists can prioritize learning high-demand, high-value skills to enhance employability and earning potential. Overall, the analysis underscores the importance of continuous learning and staying up-to-date with emerging technologies in data science.
