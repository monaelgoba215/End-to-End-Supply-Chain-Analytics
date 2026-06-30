with raw_generated_dates as (
    select 
        seq4() as row_num
    from 
        table(generator(rowcount => 18500))
),

date_spine as (
    -- بنبدأ نجمع الأيام دي على تاريخ البداية '2000-01-01'
    select 
        dateadd(day, row_num, '2000-01-01'::date) as date_day
    from 
        raw_generated_dates
)

select
    -- 🔑 Primary Date
    cast(date_day as date) as date,

    to_number(to_char(date_day, 'YYYYMMDD')) as date_sk,

    -- 📅 Date parts
    day(date_day) as day,
    month(date_day) as month,
    year(date_day) as year,

    quarter(date_day) as quarter,

    dayname(date_day) as day_name,
    monthname(date_day) as month_name,

    weekofyear(date_day) as week_of_year,
    
    -- 📌 Extra useful fields
    dayofyear(date_day) as day_of_year,

    case 
        when quarter(date_day) = 1 then 'First'
        when quarter(date_day) = 2 then 'Second'
        when quarter(date_day) = 3 then 'Third'
        when quarter(date_day) = 4 then 'Fourth'
    end as quarter_name,

    -- 📆 Standard format
    to_char(date_day, 'MM/DD/YYYY') as standard_date,

    -- 🎯 Holiday logic
    case
        when month(date_day) = 12 and day(date_day) = 25 then 'Christmas Day'
        when month(date_day) = 1 and day(date_day) = 1 then 'New Year''s Day'
        when month(date_day) = 7 and day(date_day) = 4 then 'Independence Day'
        when month(date_day) = 2 and day(date_day) = 14 then 'Valentine''s Day'
        when month(date_day) = 10 and day(date_day) = 31 then 'Halloween'
        else null
    end as holiday_text

from date_spine
-- عشان نضمن إننا واقفين عند سنة 2050 بالظبط وميزيدش عنها
where date_day <= '2050-01-01'::date