select
    v.item_code,
    v.item_name,
    {{ area_columns() }},
    v.year,
    v.month,
    v.value as price_lcu_per_t,
    v.status as price_status,
    'https://www.fao.org/faostat/en/#data/PP' as source_url
from {{ ref('stg_producer_prices') }} as v
inner join {{ ref('areas') }} as a using (area_code)
where not v.is_annual
order by v.item_code::int, v.area_code::int, v.year, v.month
