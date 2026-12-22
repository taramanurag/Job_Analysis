WITH top_paying_job AS(
select 
    job_id, 
    job_title,
    job_location,
    salary_year_avg
FROM 
    job_postings_fact
WHERE 
    salary_year_avg IS NOT NULL AND
    job_title_short = 'Data Analyst' AND
    job_location='Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 20
)

select top_paying_job.*,
    STRING_AGG(skills_dim.skills,', ') AS skills
from
    top_paying_job
    inner JOIN skills_job_dim ON top_paying_job.job_id=skills_job_dim.job_id
    inner JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
GROUP BY top_paying_job.job_id, top_paying_job.job_title,top_paying_job.job_location, top_paying_job.salary_year_avg
ORDER BY salary_year_avg DESC
