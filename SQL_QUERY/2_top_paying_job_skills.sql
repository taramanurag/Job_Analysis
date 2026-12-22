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
    --job_title_short = 'Data Analyst' --AND
    job_location='Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10
)

select top_paying_job.*,
    skills_dim.skills
from
    top_paying_job
    inner JOIN skills_job_dim ON top_paying_job.job_id=skills_job_dim.job_id
    inner JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
ORDER BY salary_year_avg DESC


/*
KEY INSIGHTS :

Python and SQL: Both are the most frequently required skills, appearing in 4 out of 6 postings.

Big Data technologies: Hadoop and Spark appear in 3 postings each.

Cloud and DevOps: AWS, Kubernetes, Docker, Terraform, Ansible, and Chef indicate infrastructure-related requirements in some roles.

Data visualization: Tableau appears in both Senior Data Scientist and Data Scientist roles.

