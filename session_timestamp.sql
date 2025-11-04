{{ config(materialized="table", schema="INPUT") }}

with session_timestamp as (
    select 's1' as session_id,
           to_timestamp_ntz('2025-10-30 14:00:00') as session_start_ts,
           to_timestamp_ntz('2025-10-30 15:05:00') as session_end_ts
    union all select 's2', to_timestamp_ntz('2025-10-31 09:20:00'), to_timestamp_ntz('2025-10-31 09:55:00')
    union all select 's3', to_timestamp_ntz('2025-10-31 16:10:00'), to_timestamp_ntz('2025-10-31 16:50:00')
    union all select 's4', to_timestamp_ntz('2025-11-01 11:00:00'), to_timestamp_ntz('2025-11-01 11:35:00')
)
select *
from session_timestamp
