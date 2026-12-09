/*
Question: What skills balance both demand and salary?
Why?: This analysis highlights the optimal skills for getting hired relatively quickly at an appropriate salary

framework:
- create a scoring metric that combines skills count and median salary to identify the most valuable skills
*/

SELECT 
    skills, 
    ROUND(MEDIAN(salary_year_avg),0)::INT as 'median_salary',
    COUNT(*) as skills_count,
    ROUND(LN(COUNT(*)),1) AS ln_demand_count,
    ROUND((MEDIAN(salary_year_avg)*LN(COUNT(*))/1_000_000),2) as optimal_score
FROM DE_job_postings
GROUP BY skills
HAVING skills_count > 100
ORDER BY optimal_score desc
LIMIT 25;
/*
────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ skills_count │ ln_demand_count │ optimal_score │
│  varchar   │     int32     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ python     │        123500 │        60690 │            11.0 │          1.36 │
│ kafka      │        137500 │        14330 │             9.6 │          1.32 │
│ kubernetes │        147500 │         7141 │             8.9 │          1.31 │
│ spark      │        127500 │        27805 │            10.2 │           1.3 │
│ sql        │        117500 │        65053 │            11.1 │           1.3 │
│ docker     │        142500 │         7881 │             9.0 │          1.28 │
│ aws        │        120000 │        33107 │            10.4 │          1.25 │
│ azure      │        120000 │        34005 │            10.4 │          1.25 │
│ airflow    │        130000 │        15426 │             9.6 │          1.25 │
│ linux      │        144482 │         4775 │             8.5 │          1.22 │
│ scala      │        125000 │        14628 │             9.6 │           1.2 │
│ hadoop     │        125000 │        14494 │             9.6 │           1.2 │
│ databricks │        123800 │        14920 │             9.6 │          1.19 │
│ snowflake  │        122500 │        15259 │             9.6 │          1.18 │
│ javascript │        147500 │         2493 │             7.8 │          1.15 │
│ java       │        117500 │        17863 │             9.8 │          1.15 │
│ go         │        135000 │         4189 │             8.3 │          1.13 │
│ oracle     │        124500 │         8451 │             9.0 │          1.13 │
│ ansible    │        157500 │         1246 │             7.1 │          1.12 │
│ git        │        120000 │        10265 │             9.2 │          1.11 │
│ power bi   │        117500 │        11635 │             9.4 │           1.1 │
│ redshift   │        120000 │         9725 │             9.2 │           1.1 │
│ mongodb    │        119525 │         9756 │             9.2 │           1.1 │
│ pyspark    │        120000 │         8591 │             9.1 │          1.09 │
│ flow       │        125075 │         6128 │             8.7 │          1.09 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
  25 rows                                                           5 columns
  
  KEY TAKEAWAYS
  - python scores the highest and can therefore be seen as most optimal
  - kafka for streaming real-time data has no competing software
  - spark is the leader for data processing, considerably outperforming its nearest competitor (hadoop)
  - javascript although being sought after, doesnt translate to being worthwhile due to low demand
  - kubernetes is slightly more optimal than docker for containerisation
  - aws and azure are even - learning either is fine; similarly with databricks and snowflake
  - git is the only version control in the list
  */