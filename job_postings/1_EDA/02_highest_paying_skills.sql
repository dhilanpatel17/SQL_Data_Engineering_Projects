/*
Question: What skills are the highest paying skills for data engineers?
Why?: This allows me to further compact my learning to focus on skills which will enable me to stand-out for roles which match my target salary

framework:
- Query the job posting table and calculate the median salary for each skill posted for a data engineer
    - median is chosen to reduce effect of outliers
- Include skill frequency to identify both salary and demand
*/

SELECT 
    skills, 
    ROUND(MEDIAN(salary_year_avg),0)::INT as 'median_salary',
    COUNT(salary_year_avg) as skills_count --this change excludes job postings without a salary
FROM DE_job_postings
--WHERE salary_year_avg >0
GROUP BY skills
HAVING skills_count > 100
ORDER BY median_salary desc
LIMIT 25;
/*
┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ skills_count │
│  varchar   │     int32     │    int64     │
├────────────┼───────────────┼──────────────┤
│ kubernetes │        147500 │          219 │
│ javascript │        147500 │          161 │
│ linux      │        144482 │          185 │
│ docker     │        142500 │          219 │
│ kafka      │        137500 │          432 │
│ go         │        135000 │          195 │
│ airflow    │        130000 │          327 │
│ spark      │        127500 │          668 │
│ flow       │        125075 │          252 │
│ terraform  │        125000 │          104 │
│ scala      │        125000 │          312 │
│ hadoop     │        125000 │          363 │
│ oracle     │        124500 │          295 │
│ databricks │        123800 │          393 │
│ python     │        123500 │         1632 │
│ snowflake  │        122500 │          515 │
│ aws        │        120000 │          922 │
│ redshift   │        120000 │          337 │
│ azure      │        120000 │          825 │
│ pyspark    │        120000 │          146 │
│ git        │        120000 │          221 │
│ bigquery   │        120000 │          138 │
│ c#         │        120000 │          139 │
│ postgresql │        119750 │          172 │
│ mongodb    │        119525 │          200 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns
 
 KEY TAKEAWAYS
 containerisation skills (Kubernetes, Docker) command the highest median salaries for data engineering specific skills
 Data engineers who can also programme in javascript and operate in linux may have a salary advantage
 Beyond that, certain skills dont seem to demand a higher salary compared to the others
  */


