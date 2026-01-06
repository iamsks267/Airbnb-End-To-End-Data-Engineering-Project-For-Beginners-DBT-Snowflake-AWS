{{ 
    config(materialized='incremental',
    keys='listing_id') 
}}

SELECT LISTING_ID
     , HOST_ID
     , PROPERTY_TYPE
     , ROOM_TYPE
     , CITY
     , COUNTRY
     , ACCOMMODATES
     , BATHROOMS
     , BEDROOMS
     , PRICE_PER_NIGHT
     , {{ tag('price_per_night::int') }} AS PRICE_PER_NIGHT_TAG
     , CREATED_AT
FROM 
    {{ ref('bronze_listings') }}