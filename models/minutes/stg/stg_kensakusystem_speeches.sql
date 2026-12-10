{# kensakusystem.jp の発言 1 件 1 行。列名と ID をそろえる。会議録の ID は取得元のシステム名から始めて、他のシステムの会議録と重ならないようにする。同じ発言が取り直しで 2 回入ったときは、後に取った方を残す #}

select
    'kensakusystem' as source_system,
    'kensakusystem:' || lg_code || ':' || file_name as meeting_id,
    'kensakusystem:' || lg_code || ':' || file_name || ':' || speech_order as speech_id,
    lg_code as local_government_code,
    assembly,
    session,
    meeting_name,
    date,
    speech_order,
    speaker,
    speech,
    speech_url,
    regexp_replace(speech_url, '&startPos=\d+$', '&startPos=0') as meeting_url,
    fetched_at as retrieved_at
from {{ ref('raw_kensakusystem_speeches') }}
qualify row_number() over (partition by lg_code, file_name, speech_order order by fetched_at desc) = 1
