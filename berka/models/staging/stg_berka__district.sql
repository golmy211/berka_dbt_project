with source as (
    select 
        a1 as district_id,
        a2 as district_name,
        a3 as region,
        a4 as inhabitants,
        a5 as municipalities_0_499,
        a6 as municipalities_500_1999,
        a7 as municipalities_2000_9999,
        a8 as municipalities_10000_plus,
        a9 as cities,
        a10 as urban_inhabitants_ratio,
        a11 as avg_salary,
        try_cast(a12 as double) as unemployment_rate_1995,
        a13 as unemployment_rate_1996,
        a14 as entrepreneurs_per_1000,
        try_cast(a15 as bigint) as crimes_committed_1995,
        a16 as crimes_committed_1996
    from {{ source('berka', 'district') }}
)

select * from source 
