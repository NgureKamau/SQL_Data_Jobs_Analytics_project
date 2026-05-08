/* Question: What are the top skills bases on salary?
-Look at the avearge salary assosciated with each skill for data analyst positions
-Focus on roles that have specified salaries, regadless of location
-Why? It reveals how different skills impact salary levels for Data Analyst and
    help identify the most financially rewarding skills to acquire or improve
    */

SELECT 
        skills as skill_name,
        type as skill_type,
       ROUND(Avg(salary_year_avg), 0) as avg_skill_salary
FROM job_postings_fact as jpf
INNER JOIN skills_job_dim as job
on jpf.job_id = job.job_id
INNER JOIN skills_dim as dim
On dim. skill_id = job.skill_id
WHERE salary_year_avg IS NOT NULL
AND job_title_short = 'Data Analyst'
GROUP BY skills,type
ORDER BY avg_skill_salary DESC
LIMIT 100;