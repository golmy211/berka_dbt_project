with districts as(
    select * 
    from {{ ref('stg_berka__district') }}
)

select 
    district_id,
    district_name,
    region,
    inhabitants,
    municipalities_0_499,
    municipalities_500_1999,
    municipalities_2000_9999,
    municipalities_10000_plus,
    cities,
    urban_inhabitants_ratio,
    avg_salary,
    unemployment_rate_1995,
    unemployment_rate_1996,
    entrepreneurs_per_1000,
    crimes_committed_1995,
    crimes_committed_1996,
    case 
        when inhabitants < 100000 then 'small'
        when inhabitants < 140000 then 'medium'
        else 'large'
        end as district_size_band,
    case 
        when urban_inhabitants_ratio < 50 then 'rural'
        when urban_inhabitants_ratio < 70 then 'mixed'
        else 'urban'
        end as urbanization_band,
    
    case 
        when avg_salary < 8500 then 'low'
        when avg_salary < 9300 then 'mid'
        else 'high'
        end as salary_band
from districts 
