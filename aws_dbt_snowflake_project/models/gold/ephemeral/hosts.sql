{{
    config(
        materialized='ephemeral'
    )
}}

WITH hosts AS (
    SELECT 
        host_id,
        host_name,
        host_since,
        is_superhost,
        response_rate,
        response_rate_quality,
        host_created_at
    FROM 
        {{ ref('obt') }}
)
SELECT distinct h.* FROM hosts h