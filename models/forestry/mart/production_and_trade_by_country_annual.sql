with v as (
    select
        item_code,
        item_name,
        area_code,
        year,
        max(unit) filter (unit <> 'usd') as quantity_unit,
        {{ value_of('production') }} as production,
        {{ value_of('import_quantity') }} as import_quantity,
        {{ value_of('export_quantity') }} as export_quantity,
        {{ value_of('import_value') }} as import_value_usd,
        {{ value_of('export_value') }} as export_value_usd,
        {{ status_of('production') }} as production_status,
        {{ status_of('import_quantity') }} as import_quantity_status,
        {{ status_of('export_quantity') }} as export_quantity_status,
        {{ status_of('import_value') }} as import_value_status,
        {{ status_of('export_value') }} as export_value_status
    from {{ ref('stg_forestry') }}
    group by all
)

select
    v.item_code,
    v.item_name,
    {{ area_columns() }},
    v.year,
    v.* exclude (item_code, item_name, area_code, year),
    'https://www.fao.org/faostat/en/#data/FO' as source_url
from v
inner join {{ ref('areas') }} as a using (area_code)
order by v.item_code::int, v.area_code::int, v.year
