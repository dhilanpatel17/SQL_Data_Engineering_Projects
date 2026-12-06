--STEP 4: Mart - create skills demand mart

DROP SCHEMA IF EXISTS skills_mart CASCADE;
CREATE SCHEMA skills_mart;


-- create dim_skills
--skills_dim uses foreign keys so CREATE TABLE AS SELECT (CTAS) isnt applicable --> need to use create + insert into
DROP TABLE IF EXISTS skills_mart.dim_skills;
CREATE TABLE skills_mart.dim_skills (
    skill_id INT PRIMARY KEY,
    skills VARCHAR,
    type VARCHAR
);
INSERT INTO skills_mart.dim_skills
SELECT
    skill_id,
    skills,
    type
FROM skills_dim;



-- create dim_date_month
DROP TABLE IF EXISTS skills_mart.dim_date_month;
CREATE TABLE skills_mart.dim_date_month (
    month_start_date DATE PRIMARY KEY,
    year INT,
    month INT,
    quarter INT,
    quarter_name VARCHAR,
    year_quarter VARCHAR
);
INSERT INTO skills_mart.dim_date_month (
    month_start_date,
    year,
    month,
    quarter,
    quarter_name,
    year_quarter
)
SELECT DISTINCT
    DATE_TRUNC('month',job_posted_date) as month_start_date,
    EXTRACT(YEAR FROM job_posted_date) as year,
    EXTRACT(MONTH FROM job_posted_date) as month,
    EXTRACT(QUARTER FROM job_posted_date) as quarter,
    'Q-'|| EXTRACT(QUARTER FROM job_posted_date)::VARCHAR as quarter_name,
    EXTRACT(YEAR FROM job_posted_date)::VARCHAR || '-Q'|| EXTRACT(QUARTER FROM job_posted_date)::VARCHAR AS year_quarter
FROM job_postings_fact
ORDER BY month_start_date;

DROP TABLE IF EXISTS skills_mart.fact_skill_demand_monthly;
CREATE TABLE skills_mart.fact_skill_demand_monthly (
    skill_id int,
    month_start_date date,
    job_title_short VARCHAR,
    postings_count int,
    remote_postings_count int,
    health_insurance_postings_count int,
    no_degree_mentioned int,
    PRIMARY KEY (skill_id, month_start_date, job_title_short),
    FOREIGN KEY (skill_id) REFERENCES skills_mart.dim_skills(skill_id),
    FOREIGN KEY (month_start_date) REFERENCES skills_mart.dim_date_month(month_start_date)
);

INSERT INTO skills_mart.fact_skill_demand_monthly (
    skill_id,
    month_start_date,
    job_title_short,
    postings_count,
    remote_postings_count,
    health_insurance_postings_count,
    no_degree_mentioned
)
WITH job_posting_prep AS (
SELECT
    sjd.skill_id,
    DATE_TRUNC('month',jpf.job_posted_date) as month_start_date,
    jpf.job_title_short,
    --convert boolean flags to 1 or 0
    CASE WHEN jpf.job_work_from_home = TRUE THEN 1 ELSE 0 END AS is_remote,
    CASE WHEN jpf.job_health_insurance = TRUE THEN 1 ELSE  0 END AS has_health_insurance,
    CASE WHEN jpf.job_no_degree_mention = TRUE then 1 ELSE 0 END AS no_degree_mentioned
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd on jpf.job_id = sjd.job_id
)
SELECT
    skill_id,
    month_start_date,
    job_title_short,
    count(*) as postings_count,
    SUM(is_remote) as remote_postings_count,
    SUM(has_health_insurance) AS health_insurance_postings_count,
    SUM(no_degree_mentioned) AS no_degree_postings_count
FROM
    job_posting_prep
GROUP BY ALL
ORDER BY skill_id, month_start_date, job_title_short;

---   data validation   ---
SELECT 'skill dimension' as table_name, count(*) record_count from skills_mart.dim_skills
UNION ALL
SELECT 'date month dimension', count(*) from skills_mart.dim_date_month
UNION ALL
SELECT 'skill demand fact', count(*) from skills_mart.fact_skill_demand_monthly
;

SELECT '=== Skill Dimension Sample ===' AS info;
SELECT * FROM skills_mart.dim_skills LIMIT 10;

SELECT '=== Date Month Dimension Sample ===' AS info;
SELECT * FROM skills_mart.dim_date_month ORDER BY month_start_date DESC LIMIT 10;
