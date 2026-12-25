select
    v.item_code,
    v.item_name,
    {{ area_columns() }},
    v.measure,
    v.unit,
    v.year,
    v.value,
    v.status,
    'https://www.fao.org/faostat/en/#data/QCL' as source_url
from {{ ref('stg_production') }} as v
inner join {{ ref('areas') }} as a using (area_code)
where v.item_code not in (select item_code from {{ ref('crop_production_by_country_annual') }})
order by v.item_code::int, v.measure, v.unit, v.area_code::int, v.year
