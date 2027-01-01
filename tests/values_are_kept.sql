-- 配布元の値の数が、公開するテーブルの値の数と同じ
select 'production' as table_name, a.n as source_values, b.n as published_values
from (select count("Value") as n from {{ ref('raw_production') }}) as a,
    (select (select count(production_t) + count(area_harvested_ha) + count(yield_kg_per_ha) from {{ ref('crop_production_by_country_annual') }}) + (select count(value) from {{ ref('livestock_and_processed_production_by_country_annual') }}) as n) as b
where a.n <> b.n
union all
select 'producer_prices', a.n, b.n
from (select count("Value") as n from {{ ref('raw_producer_prices') }}) as a,
    (select (select count(price_usd_per_t) + count(price_lcu_per_t) + count(price_slc_per_t) + count(price_index) from {{ ref('producer_prices_by_country_annual') }}) + (select count(*) from {{ ref('producer_prices_by_country_monthly') }}) as n) as b
where a.n <> b.n
union all
select 'trade', a.n, b.n
from (select count(*) as n from (select distinct item_code, area_code, year, measure, unit from {{ ref('stg_trade') }} where value is not null)) as a,
    (select count(import_quantity_t) + count(import_quantity_head) + count(import_value_usd) + count(export_quantity_t) + count(export_quantity_head) + count(export_value_usd) + count(import_value_constant_usd) + count(export_value_constant_usd) as n from {{ ref('trade_by_country_annual') }}) as b
where a.n <> b.n
union all
select 'forestry', a.n, b.n
from (select count("Value") as n from {{ ref('raw_forestry') }}) as a,
    (select count(production) + count(import_quantity) + count(export_quantity) + count(import_value_usd) + count(export_value_usd) as n from {{ ref('production_and_trade_by_country_annual') }}) as b
where a.n <> b.n
union all
select 'fisheries', a.n, b.n
from (select count(value) as n from {{ ref('stg_fish_production') }}) as a,
    (select count(production_t) + count(production_head) + count(value_usd) as n from {{ ref('production_by_country_annual') }}) as b
where a.n <> b.n
