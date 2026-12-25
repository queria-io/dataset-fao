with v as (
    select
        item_code,
        item_name,
        area_code,
        year,
        {{ value_of('usd') }} as price_usd_per_t,
        {{ value_of('lcu') }} as price_lcu_per_t,
        {{ value_of('slc') }} as price_slc_per_t,
        {{ value_of('index') }} as price_index,
        coalesce({{ status_of('lcu') }}, {{ status_of('slc') }}, {{ status_of('usd') }}) as price_status,
        {{ status_of('index') }} as price_index_status
    from {{ ref('stg_producer_prices') }}
    where is_annual
    group by all
)

select
    v.item_code,
    v.item_name,
    {{ area_columns() }},
    v.year,
    v.* exclude (item_code, item_name, area_code, year),
    'https://www.fao.org/faostat/en/#data/PP' as source_url
from v
inner join {{ ref('areas') }} as a using (area_code)
order by v.item_code::int, v.area_code::int, v.year
