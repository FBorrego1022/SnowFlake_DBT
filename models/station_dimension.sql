with bike as (

    select 
    start_station_id as Station_ID,
    start_station_name as Station_Name,
    start_lat as Station_Lat,
    start_lng as Station_Long
    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'
)

select * from bike