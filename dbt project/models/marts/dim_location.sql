select
    row_number() over (order by cty.city_id) as city_sk,

    cty.city_id,
    cty.city_name,

    st.state_province_id,
    st.state_province_name,

    co.country_id,
    co.country_name,

    co.region,
    co.sub_region,
    co.continent,

    cty.latitude,
    cty.longitude

from {{ ref('stg_cities') }} cty

left join {{ ref('stg_state') }} st
    on cty.state_province_id = st.state_province_id

left join {{ ref('stg_countries') }} co
    on st.country_id = co.country_id