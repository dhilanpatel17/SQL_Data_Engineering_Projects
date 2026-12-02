/*
Question: What are the most looked for skills for data engineers?
Why?: This will allow me to compact my learning path and focus my time on learning the skills which will stand out to recruiters

framework:
- Query the data_jobs database to find top 10 in-demand skills for data engineers
*/

-- temporary table for the extracted data engineer roles
DROP TABLE IF EXISTS DE_job_postings;

CREATE TEMP TABLE DE_job_postings AS
SELECT *
FROM job_postings_fact jbf
INNER JOIN skills_job_dim sjd on jbf.job_id = sjd.job_id
INNER JOIN skills_dim sd on sjd.skill_id = sd.skill_id
WHERE lOWER(jbf.job_title) = 'data engineer'; 

-- only data engineer roles as this is what im targeting - senior, junior, lead, etc. are not what im looking for so will only introduce more noise

--Query for top 10 skills by count in all data engineer job postings
SET VARIABLE tot = (SELECT count(DISTINCT job_id) from DE_job_postings);

SELECT 
    skills, 
    count(DISTINCT job_id) as skills_count,
    ROUND(skills_count/getvariable('tot')*100,2) as percentage
FROM DE_job_postings
GROUP BY skills
order by count(job_id) desc
LIMIT 10;

/* RESULT
┌────────────┬──────────────┬────────────┐
│   skills   │ skills_count │ percentage │
│  varchar   │    int64     │   double   │
├────────────┼──────────────┼────────────┤
│ sql        │        65053 │      73.26 │
│ python     │        60690 │      68.35 │
│ azure      │        34005 │       38.3 │
│ aws        │        33107 │      37.28 │
│ spark      │        27805 │      31.31 │
│ java       │        17863 │      20.12 │
│ airflow    │        15426 │      17.37 │
│ snowflake  │        15259 │      17.18 │
│ databricks │        14920 │       16.8 │
│ scala      │        14628 │      16.47 │
└────────────┴──────────────┴────────────┘
  10 rows                      3 columns

KEY TAKEAWAYS
- SQL and Python are fundamental, appearing in over 2/3 of postings
- Cloud infrastructure (azure and aws) are the next most sought after sitting at a third of job postings
- Beyond these skills, the curve flattens with no real hierarchy of demand
- Data warehousing is a theme that pops up with snowflake and databricks appearing in the top 10
*/

