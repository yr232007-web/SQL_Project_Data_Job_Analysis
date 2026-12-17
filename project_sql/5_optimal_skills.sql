

WITH skills_demand AS (
    SELECT
        sjd.skill_id,
        sd.skills,
        COUNT(sjd.skill_id) AS skill_count

    FROM job_postings_fact AS jpf

    INNER JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id

    INNER JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id

    WHERE
        jpf.job_title_short = 'Data Analyst'
        AND jpf.job_location = 'Anywhere'
        AND jpf.salary_year_avg IS NOT NULL

    GROUP BY
        sjd.skill_id,
        sd.skills
),

avg_salary AS (
    SELECT
        sjd.skill_id,
        sd.skills,
        ROUND(AVG(jpf.salary_year_avg), 0) AS avg_salary

    FROM job_postings_fact AS jpf

    INNER JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id

    INNER JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id

    WHERE
        jpf.job_title_short = 'Data Analyst'
        AND jpf.salary_year_avg IS NOT NULL
        AND jpf.job_location = 'Anywhere'

    GROUP BY
        sjd.skill_id,
        sd.skills
)

SELECT
    sd.skill_id,
    sd.skills,
    sd.skill_count,
    av.avg_salary

FROM skills_demand AS sd

INNER JOIN avg_salary AS av
    ON sd.skill_id = av.skill_id

ORDER BY
    av.avg_salary DESC,
    sd.skill_count DESC
    
LIMIT 10;