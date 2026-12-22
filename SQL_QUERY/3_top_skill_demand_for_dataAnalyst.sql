

SELECT skill_id, (SELECT skills from skills_dim
where 
skills_dim.skill_id=skills_job_dim.skill_id) AS skill_name
FROM skills_job_dim
where job_id IN (
select job_id
FROM job_postings_fact
WHERE job_title_short='Data Analyst'
)
GROUP BY skill_id
ORDER BY count(job_id) DESC
LIMIT 5;


-- Using join (easy in this case)

SELECT
    sd.skill_id,
    sd.skills AS skill_name
FROM skills_job_dim AS sjd
INNER JOIN job_postings_fact AS jp
    ON sjd.job_id = jp.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jp.job_title_short = 'Data Analyst'
GROUP BY sd.skill_id, sd.skills
ORDER BY count(sjd.job_id) DESC
LIMIT 5;









