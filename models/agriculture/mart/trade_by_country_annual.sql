-- 単位の違う行が 1 つの品目・国・年に並ぶのは Other rodents の地域の合計だけで、足すと地域の合計になる
with v as (
    select
        item_code,
        item_name,
        area_code,
        year,
        {{ total_of('import_quantity', 't') }} as import_quantity_t,
        {{ total_of('import_quantity', 'head') }} as import_quantity_head,
        {{ total_of('import_value', 'usd') }} as import_value_usd,
        {{ total_of('import_value_constant', 'usd') }} as import_value_constant_usd,
        {{ total_of('export_quantity', 't') }} as export_quantity_t,
        {{ total_of('export_quantity', 'head') }} as export_quantity_head,
        {{ total_of('export_value', 'usd') }} as export_value_usd,
        {{ total_of('export_value_constant', 'usd') }} as export_value_constant_usd,
        max_by(status, unit) filter (measure = 'import_quantity') as import_quantity_status,
        {{ status_of('import_value') }} as import_value_status,
        {{ status_of('import_value_constant') }} as import_value_constant_status,
        max_by(status, unit) filter (measure = 'export_quantity') as export_quantity_status,
        {{ status_of('export_value') }} as export_value_status,
        {{ status_of('export_value_constant') }} as export_value_constant_status
    from {{ ref('stg_trade') }}
    group by all
)

select
    v.item_code,
    v.item_name,
    {{ area_columns() }},
    v.year,
    v.* exclude (item_code, item_name, area_code, year),
    'https://www.fao.org/faostat/en/#data/TCL' as source_url
from v
inner join {{ ref('areas') }} as a using (area_code)
order by v.item_code::int, v.area_code::int, v.year
