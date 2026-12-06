--STEP 2: DW - Load data from csv files into tables

INSERT INTO company_dim(company_id, name)
SELECT company_id, name
FROM read_csv(
    'https://storage.googleapis.com/sql_de/company_dim.csv',
    AUTO_DETECT = TRUE,
    HEADER = TRUE
    );

--have to make skills_dim here due to foreign key restraints of other tables
INSERT INTO skills_dim(skill_id, skills,type)
SELECT skill_id, skills,type
FROM read_csv(
    'https://storage.googleapis.com/sql_de/skills_dim.csv',
    AUTO_DETECT = TRUE,
    HEADER = TRUE
    )
WHERE skills IS NOT NULL;

-- have to do job_posting_fact --> skills_job_dim table has foreign key restraint of job_id in job_posting_fact
INSERT INTO job_postings_fact (
    job_id, company_id, job_title_short, job_title, job_location, 
    job_via, job_schedule_type, job_work_from_home, search_location,
    job_posted_date, job_no_degree_mention, job_health_insurance, 
    job_country, salary_rate, salary_year_avg, salary_hour_avg
)
SELECT 
    job_id, company_id, job_title_short, job_title, job_location, 
    job_via, job_schedule_type, job_work_from_home, search_location,
    job_posted_date, job_no_degree_mention, job_health_insurance, 
    job_country, salary_rate, salary_year_avg, salary_hour_avg
FROM read_csv('https://storage.googleapis.com/sql_de/job_postings_fact.csv', 
    AUTO_DETECT=true,
    HEADER=true);

INSERT INTO skills_job_dim (skill_id,job_id)
SELECT skill_id, job_id
FROM read_csv('https://storage.googleapis.com/sql_de/skills_job_dim.csv',
    AUTO_DETECT=true,
    HEADER=true);