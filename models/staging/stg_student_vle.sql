SELECT
    TRIM(code_module) AS code_module,
    TRIM(code_presentation) AS code_presentation,
    CAST(id_student AS INTEGER) AS id_student,
    CAST(id_site AS INTEGER) AS id_site,
    CAST(date AS INTEGER) AS activity_date,
    CAST(sum_click AS INTEGER) AS sum_click
FROM {{ source('bronze', 'student_vle') }}