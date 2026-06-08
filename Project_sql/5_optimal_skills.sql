/* Question: What are the most optimal skills to learn( aka high demand and high paying)
-i dentify skills in high demand associated with high average salaries for data analyst roles
-focus on remote roles with specified salies
-Why? Target skills that offer job security (high demand) and finacial benefits (high salaries)
offering stragetic insights into for career development in data analystics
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
        skills as skill_name,
        type as skill_type,
        Avg(salary_year_avg) as avg_skill_salary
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

SELECT
skills as skill_name,
count(sjd.job_id) as skills_count,
ROUND(avg(salary_year_avg) :: numeric, 2) as avg_skill_salary
from job_postings_fact as jpf
inner join skills_job_dim as sjd
on jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
on sd.skill_id = sjd.skill_id
where job_title_short = 'Data Analyst' 
AND salary_year_avg IS NOT NULL
GROUP BY skills
HAVING count(sjd.job_id)>= 30
ORDER BY avg_skill_salary DESC, skills_count DESC
limit 100
