with trips as (

    select 
    ride_id,
    rideeable_type,
    date(to_timestamp(started_at)) as Trip_Date,
    start_station_id as Start_station_id,
    ent_station_id as end_station_id,
    member_csual as member_casual,
    to_timestamp(ended_at) - to_timestamp(started_at),
    timestampdiff(second,to_timestamp(started_at), to_timestamp(ended_at)) as trip_duration_seconds
    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'
)

select 
* 
from trips