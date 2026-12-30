with cte as (
    select
        to_timestamp(started_at),
        date(to_timestamp(started_at)) as date_started_at,
        hour(to_timestamp(started_at)) as hour_started_at,
        dayname(to_timestamp(started_at)),
        {{day_type('started_at')}} as day_type,
        month(to_timestamp(started_at)),
        {{get_season('started_at')}} as Station_of_year,
        {{function1('started_at')}}
    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'
)

select * from cte