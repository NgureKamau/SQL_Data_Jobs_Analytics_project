/* Question: What are the top in demand skills for Data Analysts/
-Join job postings to inner join table similar to query 2
-Identify the top 5 in-demand skills fro a data analyst
- focus on all job postings 
-Why? Retrieves the top 5skills with highest demand in job market,
-providing insight into the most valuable skills for job sekers. 
*/



SELECT
        skills as skill_name,
        count(jpf.job_id) as skill_count
FROM job_postings_fact as jpf
INNER JOIN skills_job_dim as job
    ON jpf.job_id = job.job_id
INNER JOIN skills_dim as dim
    ON job.skill_id = dim. skill_id
WHERE job_title_short = 'Data Analyst'
GROUP BY skills
ORDER BY skill_count DESC
limit 5;




SELECT
skill_name,
skill_count
FROM 
    (
        SELECT
    skills as skill_name,
    count(jpf.job_id) as skill_count
    FROM job_postings_fact as jpf
    INNER JOIN skills_job_dim as job
    ON jpf.job_id = job.job_id
    INNER JOIN skills_dim as dim
    ON job.skill_id = dim. skill_id
    WHERE job_title_short = 'Data Analyst'
    GROUP BY skills
    ORDER BY skill_count DESC
    limit 5
    );
