select 
    job_id, 
    job_title_short, 
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg
FROM 
    job_postings_fact
WHERE 
    salary_year_avg IS NOT NULL AND
    job_title_short = 'Data Analyst' AND
    job_location='Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10;


--SELECT *
--FROM job_postings_fact
--WHERE salary_year_avg=(SELECT max(salary_year_avg)
--FROM job_postings_fact)
--;
