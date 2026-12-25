-- CPC の 01（農産物）の品目と、収穫面積のある合計（Cereals, primary など）
with crops as (
    select item_code
    from {{ ref('stg_production') }}
    group by item_code
    having any_value(cpc_code) like '01%' or bool_or(measure = 'area_harvested')
),

v as (
    select
        item_code,
        item_name,
        area_code,
        year,
        {{ value_of('production') }} as production_t,
        {{ value_of('area_harvested') }} as area_harvested_ha,
        {{ value_of('yield') }} as yield_kg_per_ha,
        {{ status_of('production') }} as production_status,
        {{ status_of('area_harvested') }} as area_harvested_status,
        {{ status_of('yield') }} as yield_status
    from {{ ref('stg_production') }}
    where item_code in (select item_code from crops)
    group by all
)

select
    v.item_code,
    v.item_name,
    {{ area_columns() }},
    v.year,
    v.* exclude (item_code, item_name, area_code, year),
    'https://www.fao.org/faostat/en/#data/QCL' as source_url
from v
inner join {{ ref('areas') }} as a using (area_code)
order by v.item_code::int, v.area_code::int, v.year
