{# 発言 1 件 1 行。まだ無い会議録の発言だけを追記する。会議録は登録後に書き換えない前提で、前回の行は残す #}
{{ config(materialized='incremental', incremental_strategy='append') }}

with all_speeches as (
    select * from {{ ref('stg_voices_speeches') }}
    union all by name
    select * from {{ ref('stg_kensakusystem_speeches') }}
)

select
    speech_id,
    meeting_id,
    source_system,
    local_government_code,
    assembly,
    date,
    meeting_name,
    speech_order,
    speaker,
    speech,
    speech_url as source_url,
    retrieved_at
from all_speeches
{% if is_incremental() %}
where meeting_id not in (select meeting_id from {{ this }})
{% endif %}
order by local_government_code, date, meeting_id, speech_order
