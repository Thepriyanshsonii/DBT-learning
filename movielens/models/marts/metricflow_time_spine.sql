with days as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="cast('1995-01-01' as date)",
        end_date="cast('2030-01-01' as date)"
    ) }}
)

select cast(date_day as date) as date_day from days
