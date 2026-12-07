SELECT
    COUNT(*)
FROM
    job_postings_fact;


 SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM 
    job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id;
LIMIT

SELECT *
FROM skills_job_dim
LIMIT 10;

SELECT *
FROM skills_dim
LIMIT 10;

SELECT
    COUNT(jpf.job_title_short) AS job_count,
    jpf.job_title_short,
FROM job_postings_fact AS jpf
FULL JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
GROUP BY
    jpf.job_title_short
ORDER BY
    job_count DESC
LIMIT 25;

SELECT * 
FROM job_postings_fact jpf1
JOIN job_postings_fact jpf2
ON jpf1.job_title_short = jpf2.job_title_short
ORDER BY
    jpf1 DESC
LIMIT 10;

SELECT
    COUNT(jpf.job_title_short) AS job_count,
    jpf.job_title_short,
FROM job_postings_fact AS jpf
FULL JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
GROUP BY
    jpf.job_title_short
ORDER BY
    job_count DESC
LIMIT 25;


EXPLAIN ANALYZE
SELECT
    cd.name company_name,
    COUNT(jpf.job_id) posting_count,
    jpf.job_country
FROM
    job_postings_fact jpf
LEFT JOIN company_dim cd
    ON cd.company_id = jpf.company_id
WHERE jpf.job_country = 'United States'
GROUP BY
    cd.name,
    jpf.job_country
HAVING posting_count > 3000
ORDER BY
    posting_count DESC
LIMIT 10;
