{{ config(materialized='table', schema='OUTPUT') }}

-- Summarize sessions per user by joining the two input models
with session_data as (
    select
        uc.user_id,
        uc.session_id,
        uc.channel,
        st.session_start_ts,
        st.session_end_ts,
        datediff('minute', st.session_start_ts, st.session_end_ts) as session_duration_min
    from {{ ref('user_session_channel') }} uc
    join {{ ref('session_timestamp') }} st
      on uc.session_id = st.session_id
),
session_summary as (
    select
        user_id,
        count(distinct session_id)          as total_sessions,
        round(avg(session_duration_min), 2) as avg_session_duration_min,
        count_if(channel = 'email')         as email_sessions,
        count_if(channel = 'organic')       as organic_sessions,
        count_if(channel = 'paid_search')   as paid_sessions,
        count_if(channel = 'social')        as social_sessions
    from session_data
    group by user_id
)
select *
from session_summary;
