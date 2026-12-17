SELECT 

    skills_dim.skills,
    count(skills_job_dim.skill_id) as skill_count
from
    job_postings_fact

inner join skills_job_dim 
    on job_postings_fact.job_id = skills_job_dim.job_id

inner join skills_dim
    on skills_job_dim.skill_id = skills_dim.skill_id


where 
    job_postings_fact.job_title_short = 'Data Analyst'
    and job_postings_fact.job_location = 'Anywhere'

group by 
    skills_dim.skills

order by 
    skill_count DESC
limit 5

 