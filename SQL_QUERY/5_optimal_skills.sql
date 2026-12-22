WITH average_salary AS (
SELECT
    sd.skill_id,
    --sd.skills AS skill_name,
    round(avg(salary_year_avg),0) as avg_salary
FROM skills_job_dim AS sjd
INNER JOIN job_postings_fact AS jp
    ON sjd.job_id = jp.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jp.job_title_short = 'Data Analyst' AND 
    salary_year_avg IS NOT NULL AND
    job_work_from_home IS TRUE
GROUP BY sd.skill_id
ORDER BY avg_salary DESC

), 
demand_skill AS (
SELECT
    sd.skill_id,
    sd.skills AS skill_name,
    count(sjd.job_id) AS demand
FROM skills_job_dim AS sjd
INNER JOIN job_postings_fact AS jp
    ON sjd.job_id = jp.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jp.job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_work_from_home IS TRUE
GROUP BY sd.skill_id, sd.skills
ORDER BY count(sjd.job_id) DESC

)

SELECT demand_skill.*,average_salary.avg_salary
from demand_skill 
inner join average_salary on demand_skill.skill_id=average_salary.skill_id
WHERE demand>10 and avg_salary>80000
ORDER BY  avg_salary DESC,demand desc



-- efficient code without ctes


SELECT
    sd.skill_id,
    sd.skills AS skill_name,
    COUNT(*) AS demand,
    ROUND(AVG(jp.salary_year_avg), 0) AS avg_salary
FROM skills_job_dim AS sjd
INNER JOIN job_postings_fact AS jp
    ON sjd.job_id = jp.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jp.job_title_short = 'Data Analyst'
    AND jp.salary_year_avg IS NOT NULL
    AND jp.job_work_from_home IS TRUE
GROUP BY
    sd.skill_id,
    sd.skills
HAVING
    COUNT(*) > 15
    AND AVG(jp.salary_year_avg) > 80000
ORDER BY
    avg_salary DESC,
    demand DESC;
