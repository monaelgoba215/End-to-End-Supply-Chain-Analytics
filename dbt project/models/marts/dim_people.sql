select
    row_number() over (order by person_id) as sales_person_sk,
    person_id,

    full_name,

    preferred_name,

    is_employee,

    is_salesperson

from {{ ref('stg_people') }}