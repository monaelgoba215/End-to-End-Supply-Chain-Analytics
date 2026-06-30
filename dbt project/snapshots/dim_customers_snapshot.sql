{% snapshot snap_dim_customers %}

{{
    config(
        target_schema='snapshots',

        unique_key='customer_sk',

        strategy='check',

        check_cols=[
            'city_name','category_name','credit_limit'
        ]
    )
}}

select *
from {{ ref('dim_customers') }}

{% endsnapshot %}