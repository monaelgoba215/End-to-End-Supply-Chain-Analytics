select
    COUNTRYID as country_id,
    COUNTRYNAME as country_name,
    FORMALNAME as formal_name,

    CONTINENT as continent,
    REGION as region,
    SUBREGION as sub_region,

    LATESTRECORDEDPOPULATION as latest_recorded_population

from {{ source('raw_data','COUNTRIES') }}