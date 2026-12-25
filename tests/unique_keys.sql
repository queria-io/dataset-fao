-- 横に並べる前の値が 1 つの組み合わせに 1 つ。重なると max が片方を捨てる
select 'production' as table_name, count(*) as n from {{ ref('stg_production') }} group by item_code, area_code, measure, unit, year having count(*) > 1
union all
select 'producer_prices', count(*) from {{ ref('stg_producer_prices') }} group by item_code, area_code, measure, year, month having count(*) > 1
union all
select 'trade', count(*) from {{ ref('stg_trade') }} where item_code <> '1150' group by item_code, area_code, measure, unit, year having count(*) > 1
