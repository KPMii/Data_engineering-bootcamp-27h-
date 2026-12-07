SELECT
    job_id,
    CAST(salary_year_avg AS DECIMAL(10, 0)) year_average
FROM job_postings_fact
WHERE year_average IS NOT NULL
LIMIT 10;