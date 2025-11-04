{{ config(materialized="table", schema="INPUT") }}

with user_session_channel as (
    select 's1' as session_id, 'u1' as user_id, 'email'       as channel
    union all select 's2', 'u1', 'organic'
    union all select 's3', 'u2', 'paid_search'
    union all select 's4', 'u3', 'social'
)
select *
from user_session_channel
