DESCRIBE

CREATE TABLE staging.job_postings_flat AS
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    jpf.job_title,
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_health_insurance,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    cd.name company_name
FROM
    data_jobs.job_postings_fact jpf
LEFT JOIN data_jobs.company_dim cd
    ON cd.company_id = jpf.company_id;

SELECT * FROM staging.job_postings_flat LIMIT 10;

--

SELECT COUNT(*) FROM staging.job_postings_flat;

SELECT
    CAST(job_id AS VARCHAR) || '-' || CAST(company_id AS VARCHAR),
    CAST(job_work_from_home AS INT) AS job_work_from_home,
    CAST(job_posted_date AS DATE) AS job_posted_date,
    CAST(salary_year_avg AS DECIMAL(10, 0)) AS salary_year_avg
FROM data_jobs.job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;

SELECT (3 + 5.5)::FLOAT ;

--
