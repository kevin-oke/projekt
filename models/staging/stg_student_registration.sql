SELECT
    TRIM(code_module) AS code_module,
    TRIM(code_presentation) AS code_presentation,
    CAST(id_student AS INTEGER) AS id_student,
    CAST(date_registration AS INTEGER) AS date_registration,
    CAST(date_unregistration AS INTEGER) AS date_unregistration
FROM {{ source('bronze', 'student_registration') }}