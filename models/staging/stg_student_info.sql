SELECT
    TRIM(code_module) AS code_module,
    TRIM(code_presentation) AS code_presentation,
    CAST(id_student AS INTEGER) AS id_student,
    NULLIF(TRIM(gender), '') AS gender,
    NULLIF(TRIM(region), '') AS region,
    NULLIF(TRIM(highest_education), '') AS highest_education,
    NULLIF(TRIM(imd_band), '') AS imd_band,
    NULLIF(TRIM(age_band), '') AS age_band,
    CAST(num_of_prev_attempts AS INTEGER) AS num_of_prev_attempts,
    CAST(studied_credits AS INTEGER) AS studied_credits,
    NULLIF(TRIM(disability), '') AS disability,
    NULLIF(TRIM(final_result), '') AS final_result
FROM {{ source('bronze', 'student_info') }}