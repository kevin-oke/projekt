SELECT
    TRIM(code_module) AS code_module,
    TRIM(code_presentation) AS code_presentation,
    CAST(module_presentation_length AS INTEGER) AS module_presentation_length
FROM {{ source('bronze', 'courses') }}