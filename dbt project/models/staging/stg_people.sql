select
    PERSONID as person_id,
    FULLNAME as full_name,
    PREFERREDNAME as preferred_name,
    SEARCHNAME as search_name,

    ISSALESPERSON as is_salesperson,
    ISEMPLOYEE as is_employee

from {{ source('raw_data','PEOPLE') }}