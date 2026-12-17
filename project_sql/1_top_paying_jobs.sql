-- Query 1
SELECT
    job_id,
    job_title,
    salary_year_avg AS salary,
    name as company_name

from
    job_postings_fact

left JOIN company_dim
    on job_postings_fact.company_id = company_dim.company_id

WHERE
    salary_year_avg IS NOT NULL
    AND job_location = 'Anywhere'
    AND job_title IS NOT NULL
    AND job_title = 'Data Analyst'

order by
    salary DESC

limit 10






