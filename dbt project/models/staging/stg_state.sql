select
    STATEPROVINCEID as state_province_id,
    STATEPROVINCENAME as state_province_name,
    STATEPROVINCECODE as state_province_code,

    COUNTRYID as country_id,

    SALESTERRITORY as sales_territory,

    try_to_number(nullif(trim(LATESTRECORDEDPOPULATION), 'NULL')) as latest_recorded_population

from {{ source('raw_data','STATE_PROVINCES') }}