SELECT
    CAST(id_assessment AS INTEGER) AS id_assessment,
    CAST(id_student AS INTEGER) AS id_student,
    CAST(date_submitted AS INTEGER) AS date_submitted,
    CASE
        WHEN CAST(is_banked AS INTEGER) = 1 THEN TRUE
        WHEN CAST(is_banked AS INTEGER) = 0 THEN FALSE
        else null
    end as is_banked,
    CAST(score AS DOUBLE PRECISION) AS score
FROM {{ source('bronze', 'student_assessment') }}