-- 横に並べる前の値が 1 つの組み合わせに 1 つ。重なると max が片方を捨てる
select 'production' as table_name, count(*) as n from {{ ref('stg_production') }} group by item_code, area_code, measure, unit, year having count(*) > 1
union all
select 'producer_prices', count(*) from {{ ref('stg_producer_prices') }} group by item_code, area_code, measure, year, month having count(*) > 1
union all
select 'trade', count(*) from {{ ref('stg_trade') }} where item_code <> '1150' group by item_code, area_code, measure, unit, year having count(*) > 1
union all
select 'forestry', count(*) from {{ ref('stg_forestry') }} group by item_code, area_code, measure, year having count(*) > 1
union all
select 'forestry_units', count(*) from {{ ref('stg_forestry') }} where unit <> 'usd' group by item_code having count(distinct unit) > 1
union all
select 'fisheries', count(*) from {{ ref('stg_fish_production') }} group by species_code, m49_code, water_area_code, production_source, measure, year having count(*) > 1
