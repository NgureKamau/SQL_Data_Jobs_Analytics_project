
/*
Question: What are the top-paying data analytics  jobs?
-Identify the top 10 highest-paying Data Analyst roles that are available remotely.
- Focuses on job postings with specified salaries (remove NULLS).
-Why? Highlight the top paying oportunites for Data Analytics, offering insights into employment opportunites.
*/

SELECT
        job_id,
        name As company_name,
        job_via,
        job_location,
        job_title_short,
        salary_year_avg,
        job_schedule_type
FROM   
        job_postings_fact
LEFT JOIN company_dim
ON job_postings_fact.company_id = company_dim.company_id
WHERE   job_location = 'Anywhere'
AND     job_title_short = 'Data Analyst'
AND     salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
        



