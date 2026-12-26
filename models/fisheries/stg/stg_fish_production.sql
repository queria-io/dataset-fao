-- 公表しない値は 0 で届くので空にする。negligible は 0 より大きく 0.5 未満の値で、0 のまま残す
with unpivoted as (
    select
        "SPECIES.ALPHA_3_CODE" as species_code,
        "COUNTRY.UN_CODE" as m49_code,
        "AREA.CODE" as water_area_code,
        "PRODUCTION_SOURCE_DET.CODE" as source_code,
        "PERIOD"::int as year,
        "MEASURE" as measure_code,
        "VALUE"::double as value,
        "STATUS" as flag
    from {{ ref('raw_fish_production') }}
    union all
    select
        "SPECIES.ALPHA_3_CODE",
        "COUNTRY.UN_CODE",
        "AREA.CODE",
        case "ENVIRONMENT.ALPHA_2_CODE" when 'IN' then 'FRESHWATER' when 'BW' then 'BRACKISHWATER' when 'MA' then 'MARINE' end,
        "PERIOD"::int,
        "MEASURE",
        ("VALUE"::decimal(24, 6) * 1000)::double,
        "STATUS"
    from {{ ref('raw_aquaculture_value') }}
)

select
    species_code,
    m49_code,
    water_area_code,
    case source_code
        when 'CAPTURE' then 'capture'
        when 'FRESHWATER' then 'aquaculture_freshwater'
        when 'BRACKISHWATER' then 'aquaculture_brackishwater'
        when 'MARINE' then 'aquaculture_marine'
    end as production_source,
    year,
    case measure_code when 'Q_tlw' then 'production' when 'Q_no_1' then 'number' when 'V_USD_1000' then 'value' end as measure,
    {{ observation_status('flag') }} as status,
    case when status not in ('suppressed', 'missing') then value end as value
from unpivoted
