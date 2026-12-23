-- Active: 1790324121799@@127.0.0.1@5432@student_analytics
SELECT
    TRIM(code_module) AS code_module,
    TRIM(code_presentation) AS code_presentation,
    CAST(id_assessment AS INTEGER) AS id_assessment,
    NULLIF(TRIM(assessment_type), '') AS assessment_type,
    CAST(date AS INTEGER) AS assessment_date,
    CAST(weight AS NUMERIC(5,2)) AS weight
FROM {{ source('bronze', 'assessments') }}