
/* Question: What skills are required for the top-paying Data Analyst jobs/
-Use the Top 10 highest paying data jobs from the previous query
-Add the specific skills required for these role
-Why? It provides a detaild look at which high paying jobs demand certain skills,
    helping job seekers understand which skills to develop that aling with the top slaries.
    */

WITH top10 As (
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
LIMIT 10)


SELECT
top10.*,
skills as skills_name
FROM top10
INNER JOIN skills_job_dim AS job
ON top10.job_id = job.job_id
INNER JOIN skills_dim as dim
ON job.skill_id = dim.skill_id
ORDER BY salary_year_avg DESC;
