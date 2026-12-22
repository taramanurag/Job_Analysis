SELECT
    sd.skills AS skill_name,
    round(avg(salary_year_avg),0) as avg_salary
FROM skills_job_dim AS sjd
INNER JOIN job_postings_fact AS jp
    ON sjd.job_id = jp.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jp.job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL
GROUP BY sd.skill_id
ORDER BY avg_salary DESC
LIMIT 25;
