select
    row_number() over (order by customer_id) as customer_sk,
    c.customer_id,
    c.customer_name,

    cc.category_name,

    cty.city_name,
    st.state_province_name,
    co.country_name,

    c.phone_number,
    c.website_url,

    c.credit_limit,

    c.account_opened_date,
    c.delivery_address_line,

    c.is_on_credit_hold,
    c.is_statement_sent

from {{ ref('stg_customers') }} c

left join {{ ref('stg_customer_categories') }} cc
    on c.customer_category_id = cc.category_id

left join {{ ref('stg_cities') }} cty
    on c.delivery_city_id = cty.city_id

left join {{ ref('stg_state') }} st
on cty.state_province_id = st.state_province_id

left join {{ ref('stg_countries') }} co
    on st.country_id = co.country_id