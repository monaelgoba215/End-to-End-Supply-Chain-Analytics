select
    CITYID as city_id,
    CITYNAME as city_name,

    STATEPROVINCEID as state_province_id,

    try_to_decimal(nullif(trim(LATITUDE), 'NULL')) as latitude,
    try_to_decimal(nullif(trim(LONGITUDE), 'NULL')) as longitude,

    try_to_number(nullif(trim(LATESTRECORDEDPOPULATION), 'NULL')) as latest_recorded_population

from {{ source('raw_data','CITIES') }}