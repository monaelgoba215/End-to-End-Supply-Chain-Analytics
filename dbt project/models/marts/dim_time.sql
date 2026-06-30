with hours as (

    select 0 as hour
    union all select 1
    union all select 2
    union all select 3
    union all select 4
    union all select 5
    union all select 6
    union all select 7
    union all select 8
    union all select 9
    union all select 10
    union all select 11
    union all select 12
    union all select 13
    union all select 14
    union all select 15
    union all select 16
    union all select 17
    union all select 18
    union all select 19
    union all select 20
    union all select 21
    union all select 22
    union all select 23
),

base as (

    select
        hour as hour24,

        -- Time formats
        cast(hour24 as string) || ':00:00' as time_24,
        
        case 
            when hour24 = 0 then 12
            when hour24 <= 12 then hour24
            else hour24 - 12
        end as hour12,

        case
            when hour24 < 12 then 'AM'
            else 'PM'
        end as am_pm

    from hours
)

select
    hour24 as TimeSK,

    time_24 as Time,

    hour24 as Hour,

    hour24 as MilitaryHour,

    0 as Minute,
    0 as Second,

    am_pm as AmPm,

    time_24 as StandardTime

from base