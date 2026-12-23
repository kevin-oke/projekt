SELECT
    CAST(id_site AS INTEGER) AS id_site,
    TRIM(code_module) AS code_module,
    TRIM(code_presentation) AS code_presentation,
    NULLIF(TRIM(activity_type), '') AS activity_type,
    CAST(week_from AS INTEGER) AS week_from,
    CAST(week_to AS INTEGER) AS week_to
FROM {{ source('bronze', 'vle') }}