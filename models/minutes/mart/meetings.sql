{# 会議録 1 件（会議の 1 日分）1 行。まだ無い会議録だけを追記する。取得元のシステムごとに同じ形にそろえた stg を 1 つにする #}
{{ config(materialized='incremental', incremental_strategy='append') }}

with all_speeches as (
    select * from {{ ref('stg_voices_speeches') }}
    union all by name
    select * from {{ ref('stg_kensakusystem_speeches') }}
)

select distinct on (meeting_id)
    meeting_id,
    source_system,
    local_government_code,
    assembly,
    session,
    meeting_name,
    date,
    count(*) over (partition by meeting_id) as speeches,
    meeting_url as source_url,
    retrieved_at
from all_speeches
{% if is_incremental() %}
where meeting_id not in (select meeting_id from {{ this }})
{% endif %}
order by meeting_id, retrieved_at desc
