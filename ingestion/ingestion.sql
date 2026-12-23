-- Active: 1790324121799@@127.0.0.1@5432@postgres
\set ON_ERROR_STOP on
\encoding UTF8

--CREATE DATABASE student_analytics;
CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.student_info (
    code_module VARCHAR(10),
    code_presentation VARCHAR(10),
    id_student INT,
    gender VARCHAR(1),
    region VARCHAR(20),
    highest_education VARCHAR(30),
    imd_band VARCHAR(10),
    age_band VARCHAR(10),
    num_of_prev_attempts INT,
    studied_credits INT,
    disability VARCHAR(1),
    final_result VARCHAR(20),
    _source_file TEXT DEFAULT 'studentInfo.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.student_registration (
    code_module VARCHAR(10),
    code_presentation VARCHAR(10),
    id_student INT,
    date_registration INT,
    date_unregistration INT,
    _source_file TEXT DEFAULT 'studentRegistration.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.student_assessment (
    id_assessment INT,
    id_student INT,
    date_submitted INT,
    is_banked SMALLINT,
    score FLOAT,
    _source_file TEXT DEFAULT 'studentAssessment.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.assessments (
    code_module VARCHAR(10),
    code_presentation VARCHAR(10),
    id_assessment INT,
    assessment_type VARCHAR(5),
    date INT,
    weight DECIMAL(5,2),
    _source_file TEXT DEFAULT 'assessments.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.courses (
    code_module VARCHAR(10),
    code_presentation VARCHAR(10),
    module_presentation_length INT,
    _source_file TEXT DEFAULT 'courses.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.student_vle (
    code_module VARCHAR(10),
    code_presentation VARCHAR(10),
    id_student INT,
    id_site INT,
    date INT,
    sum_click INT,
    _source_file TEXT DEFAULT 'studentVle.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.vle (
    id_site INT,
    code_module VARCHAR(10),
    code_presentation VARCHAR(10),
    activity_type VARCHAR(20),
    week_from INT,
    week_to INT,
    _source_file TEXT DEFAULT 'vle.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

BEGIN;

TRUNCATE
    bronze.student_info,
    bronze.student_registration,
    bronze.student_assessment,
    bronze.assessments,
    bronze.courses,
    bronze.student_vle,
    bronze.vle;

\COPY bronze.student_info (code_module, code_presentation, id_student, gender, region, highest_education, imd_band, age_band, num_of_prev_attempts, studied_credits, disability, final_result) FROM 'data/studentInfo.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', FORCE_NULL (imd_band))
\COPY bronze.student_registration (code_module, code_presentation, id_student, date_registration, date_unregistration) FROM 'data/studentRegistration.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', FORCE_NULL (date_registration, date_unregistration))
\COPY bronze.student_assessment (id_assessment, id_student, date_submitted, is_banked, score) FROM 'data/studentAssessment.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', FORCE_NULL (score))
\COPY bronze.assessments (code_module, code_presentation, id_assessment, assessment_type, date, weight) FROM 'data/assessments.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', FORCE_NULL (date))
\COPY bronze.courses (code_module, code_presentation, module_presentation_length) FROM 'data/courses.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.student_vle (code_module, code_presentation, id_student, id_site, date, sum_click) FROM 'data/studentVle.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.vle (id_site, code_module, code_presentation, activity_type, week_from, week_to) FROM 'data/vle.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', FORCE_NULL (week_from, week_to))

COMMIT;