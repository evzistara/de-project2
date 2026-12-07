-- Step 1: DW - Create star schema tables
DROP TABLE IF EXISTS skills_job_dim;

DROP TABLE IF EXISTS job_postings_fact;

DROP TABLE IF EXISTS skills_dim;

DROP TABLE IF EXISTS company_dim;

CREATE TABLE
    company_dim (company_id INTEGER PRIMARY KEY, name VARCHAR);

CREATE TABLE
    skills_dim (
        skill_id INTEGER PRIMARY KEY,
        skills VARCHAR,
        type VARCHAR
    );

CREATE TABLE
    job_postings_fact (
        job_id INTEGER PRIMARY KEY,
        company_id INTEGER,
        job_title_short VARCHAR,
        job_title varchar,
        job_location varchar,
        job_via varchar,
        job_schedule_type varchar,
        job_work_from_home boolean,
        search_location varchar,
        job_posted_date timestamp,
        job_no_degree_mention boolean,
        job_health_insurance boolean,
        job_country varchar,
        salary_rate varchar,
        salary_year_avg double,
        salary_hour_avg double,
        FOREIGN KEY (company_id) REFERENCES company_dim (company_id)
    );

CREATE TABLE
    skills_job_dim (
        job_id INTEGER,
        skill_id INTEGER,
        PRIMARY KEY (job_id, skill_id),
        FOREIGN KEY (job_id) REFERENCES job_postings_fact (job_id),
        FOREIGN KEY (skill_id) REFERENCES skills_dim (skill_id)
    );

SELECT
    table_name
FROM
    information_schema.tables
WHERE
    table_schema = 'main';