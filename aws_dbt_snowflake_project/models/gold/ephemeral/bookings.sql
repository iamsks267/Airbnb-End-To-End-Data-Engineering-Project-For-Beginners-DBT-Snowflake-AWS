{{
    config(
        materialized='ephemeral'
    )
}}

WITH bookings AS (
    SELECT 
        booking_id,
        booking_date,
        booking_status,
        booking_created_at
    FROM 
        {{ ref('obt') }}
)
SELECT distinct b.* FROM bookings b