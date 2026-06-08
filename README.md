# SQL_Data_Jobs_Analytics_project
SQL_Data_Jobs_Analytics_project. This is my first Data Analytics Project. Guided by Luke Barousse youtube SQL for Data Analytics. In this course I learned SQL from Scratch starting from SELECT*FROM Table to CTES ,Subqueries, joins and case when statements.

# Introduction

This project focused on the data analyst job market, exploring
top-paying roles, in-demand skills, and the intersection of high
demand and high salary in data analytics. Through a series of SQL
queries, I analysed real-world job posting data to uncover what
it takes to thrive as a data analyst in today's market.

📂 SQL queries used in this project:
[Project_sql folder](/Project_sql/)

📊 Data Source: Dataset provided by Luke Barousse via Hugging Face —
[data_jobs dataset](https://huggingface.co/datasets/lukebarousse/data_jobs)

---

# Background

This project was built following the
[SQL for Data Analytics course](https://youtu.be/7mz73uXD9DA?si=4E3VNWjyDK5L1WRp)
by Luke Barousse and Kelly Adams. The course provided a hands-on
introduction to SQL using a real-world dataset of over 700,000
data job postings from 2023, moving beyond syntax into real
analytical thinking.

### The questions I set out to answer were:

1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

---

# Tools I Used

For this deep dive into the data analyst job market, I relied on
the following tools:

- **SQL:** The core language used throughout this project to query,
  filter, join, and aggregate the job postings dataset to extract
  meaningful insights.

- **PostgreSQL:** Installed locally as my database management system.
  All data was loaded and queried through PostgreSQL, making it the
  engine behind every result in this project.

- **VS Code:** My primary code editor for writing and running SQL
  queries, managing project files, and authoring this README.

- **Git & GitHub:** Used for version control and publishing this
  project publicly. This was my first time using Git and GitHub,
  and working through it became a foundational part of the workflow.

---

# The Analysis

Each query in this project targeted a specific question about the
data analyst job market. Here is how I approached each one.

### 1. What are the top-paying data analyst jobs?

To identify the highest-paying roles, I filtered data analyst
positions by average yearly salary, focusing specifically on
remote jobs. This query surfaces the top 10 highest-paying
data analyst positions available anywhere.

```sql
SELECT
    job_id,
    name AS company_name,
    job_via,
    job_location,
    job_title_short,
    salary_year_avg,
    job_schedule_type
FROM
    job_postings_fact
LEFT JOIN company_dim
    ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_location = 'Anywhere'
    AND job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
```

Here is the breakdown of the top-paying data analyst roles in 2023:

- **Wide Salary Range** — The top 10 roles span from $180,000 to
  $650,000, confirming that significant earning potential exists
  within the data analytics field.
- **Diverse Employers** — Companies like Meta and AT&T appear among
  the top-paying firms, reflecting a growing demand for analyst
  talent across major industries.
- **Job Title Variety** — Roles range from Data Analyst to Director
  of Analytics, indicating a wide spectrum of specialisation and
  seniority within the field.

![Top Paying Jobs](Assests\top10_da_salaries.png)
*This Visualization was created with the help of Claude AI.*
---

### 2. What skills are required for the top-paying data analyst jobs?

Building on the first query, I added a CTE and joined additional
tables to identify the specific skills associated with each of the
top-paying roles, then ordered results by salary in descending order.

```sql
WITH top10 AS (
    SELECT
        job_id,
        name AS company_name,
        job_via,
        job_location,
        job_title_short,
        salary_year_avg,
        job_schedule_type
    FROM
        job_postings_fact
    LEFT JOIN company_dim
        ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_location = 'Anywhere'
        AND job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)

SELECT
    top10.*,
    skills AS skills_name
FROM top10
INNER JOIN skills_job_dim AS job
    ON top10.job_id = job.job_id
INNER JOIN skills_dim AS dim
    ON job.skill_id = dim.skill_id
ORDER BY salary_year_avg DESC;
```

Key findings from the top 10 roles:

- **SQL** leads with a count of 8 out of 10 job roles requiring it.
- **Python** follows closely, appearing in 7 of the 10 postings.
- **Tableau** is also highly sought after, appearing in 6 postings.

While other skills like R, Pandas, and Snowflake show varying
degrees of demand across the top roles.

![Top Paying Job Skills](Assests\top_skills_da.png)
*This Visualization was created with the help of Claude AI.*
---

### 3. What are the most in-demand skills for data analysts?

Here I analysed the full dataset to identify the skills most
frequently requested by employers across all data analyst positions.
I joined the relevant tables, grouped by skill, and sorted by
count in descending order, limiting to the top 5.

I used two alternative methods to produce the same result:

```sql
-- Method 1: Direct query
SELECT
    skills AS skill_name,
    COUNT(jpf.job_id) AS skill_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS job
    ON jpf.job_id = job.job_id
INNER JOIN skills_dim AS dim
    ON job.skill_id = dim.skill_id
WHERE job_title_short = 'Data Analyst'
GROUP BY skills
ORDER BY skill_count DESC
LIMIT 5;
```

```sql
-- Method 2: Using a subquery
SELECT
    skill_name,
    skill_count
FROM (
    SELECT
        skills AS skill_name,
        COUNT(jpf.job_id) AS skill_count
    FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS job
        ON jpf.job_id = job.job_id
    INNER JOIN skills_dim AS dim
        ON job.skill_id = dim.skill_id
    WHERE job_title_short = 'Data Analyst'
    GROUP BY skills
    ORDER BY skill_count DESC
    LIMIT 5
);
```

SQL, Excel, Python, Tableau, and Power BI make up the top 5 skills
for data analyst roles respectively:

| Rank | Skill    | Job Postings |
|------|----------|-------------|
| 1    | SQL      | 92,628      |
| 2    | Excel    | 67,031      |
| 3    | Python   | 57,326      |
| 4    | Tableau  | 46,554      |
| 5    | Power BI | 39,468      |

---

### 4. What are the top skills based on salary?

In this query I analysed the average salary associated with each
skill. I joined the relevant tables to bring in the skills column,
aggregated salary by average, grouped by skill, and ordered by
descending average salary.

```sql
SELECT
    skills AS skill_name,
    type AS skill_type,
    ROUND(AVG(salary_year_avg), 0) AS avg_skill_salary
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS job
    ON jpf.job_id = job.job_id
INNER JOIN skills_dim AS dim
    ON dim.skill_id = job.skill_id
WHERE
    salary_year_avg IS NOT NULL
    AND job_title_short = 'Data Analyst'
GROUP BY skills, type
ORDER BY avg_skill_salary DESC
LIMIT 100;
```

Key insights from the analysis:

- **High Demand for Big Data and ML Skills** — Top salaries are
  associated with big data technologies such as PySpark and ML
  tools such as DataRobot, alongside Python libraries like Pandas
  and NumPy.
- **Software Development Tools** — Tools including GitLab and
  Airflow command strong salaries, reflecting the value of
  engineering-adjacent skills.
- **Cloud Computing** — Familiarity with cloud tools such as GCP
  and Databricks is growing in demand and reflected in salaries.

| Rank | Skill        | Category      | Avg Annual Salary |
|------|--------------|---------------|-------------------|
| 1    | SVN          | Other         | $400,000          |
| 2    | Solidity     | Programming   | $179,000          |
| 3    | Couchbase    | Databases     | $160,515          |
| 4    | DataRobot    | Analyst Tools | $155,486          |
| 5    | Golang       | Programming   | $155,000          |
| 6    | MXNet        | Libraries     | $149,000          |
| 7    | dplyr        | Libraries     | $147,633          |
| 8    | VMware       | Cloud         | $147,500          |
| 9    | Terraform    | Other         | $146,734          |
| 10   | Twilio       | Sync          | $138,500          |

*Full table of 100 skills available in the query output.*

---

### 5. What are the most optimal skills to learn?

This final query combined the analysis from queries 3 and 4 to
identify skills that are both high in demand and high in average
salary — the sweet spot for any analyst deciding where to focus
their learning.

```sql
SELECT
    skills AS skill_name,
    COUNT(sjd.job_id) AS skills_count,
    ROUND(AVG(salary_year_avg)::numeric, 2) AS avg_skill_salary
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sd.skill_id = sjd.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
GROUP BY skills
HAVING COUNT(sjd.job_id) >= 30
ORDER BY avg_skill_salary DESC, skills_count DESC
LIMIT 100;
```

Key findings:

- SQL and Python offer the best balance of high demand and
  competitive salary, making them the strongest starting point
  for any aspiring data analyst.
- Tableau stands out among visualisation tools, combining strong
  market presence with a meaningful salary premium.
- Cloud and big data tools reward specialisation with higher pay,
  but serve as a second layer after the fundamentals are solid.

![Most Optimal Skills](Assests\optimal_skills_da.png)
*This Visualization was created with the help of Claude AI.*
---

# What I Learned

- **SQL Queries** — Starting from basic SELECT statements, I
  progressed to writing complex queries using CTEs and subqueries
  to break down multi-step analytical problems clearly and
  efficiently.

- **Data Aggregation** — I learned how to summarise large datasets
  using aggregation functions such as COUNT, SUM, and AVG, and how
  to apply GROUP BY and HAVING to control and refine those results.

- **Analytical Thinking** — Beyond syntax, this project taught me
  to think like an analyst — starting with a question, then
  designing a query to answer it rather than writing SQL and
  hoping for insight.

- **Git & GitHub** — Publishing this project was my first real
  experience with version control. Working through committing and
  pushing files taught me a foundational workflow I will carry
  into every future project.

---

# Conclusion

## Key Insights

1. **SQL is non-negotiable** — appearing in 92,628 postings and
   present in every top-paying role, it is the single most
   foundational skill for any data analyst regardless of seniority
   or industry.

2. **Python is the optimal skill** — balancing the highest demand
   volume among technical skills (57,326 postings) with a strong
   average salary of $101.5K, it offers the best return on
   learning investment across the board.

3. **The highest-paying roles reward specialisation** — companies
   like AT&T, Meta, and Pinterest pay $185K–$256K for analysts
   who stack cloud platforms and big data tools on top of core
   skills.

4. **Tableau dominates visualisation at the premium tier** —
   appearing in 6 of the top 10 highest-paying roles and 46,554
   postings overall, it consistently outperforms Power BI and
   Excel where salary is concerned.

5. **High salary and high demand rarely coexist** — niche tools
   like Kafka, Airflow, and Solidity command the biggest paychecks,
   but SQL, Python, and Tableau remain the pragmatic sweet spot
   where opportunity volume meets competitive pay.

---

> **Final Thought:** The data tells a clear story — there is no
> single best skill, but there is a clear strategy. Master SQL and
> Python first, layer in a cloud platform and a BI tool, then
> specialise deliberately. The analysts earning at the top of the
> market are not generalists who know everything — they are
> specialists who built on a strong foundation.

---

*This is project 1 of my data analytics portfolio.
Built during my 4-month skill development sprint — May to September 2026.*

👤 Course by [Luke Barousse](https://www.linkedin.com/in/luke-b/) |
👤 Produced by [Kelly Adams](https://www.linkedin.com/in/kellyjianadams/)
