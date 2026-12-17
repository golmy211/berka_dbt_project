with spine as (
{{ dbt_utils.date_spine(
    datepart="day",
    start_date="cast('1993-01-01' as date)",
    end_date="cast('1998-12-31' as date)"
   )
}}
) ,
dates as(
    select cast(date_day as date) as date_day
    from spine
)

select 
    extract(year from date_day) * 10000 + 
    extract(month from date_day) * 100 +
    extract(day from date_day) as date_key,
    date_day,
    extract(year from date_day) as year,
    extract(quarter from date_day) as quarter,
    extract(month from date_day) as month,
    extract(day from date_day) as day_of_month,
    {{ dbt.date_trunc('month', 'date_day') }} as first_day_of_month,
    extract(dow from date_day) as day_of_week,
    case extract(dow from date_day)
        when 0 then 'Sunday'
        when 1 then 'Monday'
        when 2 then 'Tuesday'   
        when 3 then 'Wednesday'
        when 4 then 'Thursday' 
        when 5 then 'Friday'
        when 6 then 'Saturday'
    end as day_name, 
    extract(dow from date_day) in (0, 6) as is_weekend
from dates 
