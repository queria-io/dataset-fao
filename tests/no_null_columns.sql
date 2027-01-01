-- 知らない項目・単位・印が届いたら、空のまま公開せずに止める
select 'production' as table_name, count(*) as n from {{ ref('stg_production') }} where measure is null or unit is null or status is null or (value is null) <> (status in ('missing', 'not_collected')) having count(*) > 0
union all
select 'producer_prices', count(*) from {{ ref('stg_producer_prices') }} where measure is null or status is null or value is null or (month is null) <> is_annual or (not is_annual and measure <> 'lcu') having count(*) > 0
union all
select 'trade', count(*) from {{ ref('stg_trade') }} where measure is null or unit is null or status is null or (value is null) <> (status = 'not_collected') having count(*) > 0
union all
select 'forestry', count(*) from {{ ref('stg_forestry') }} where measure is null or unit is null or status is null or (value is null) <> (status = 'missing') having count(*) > 0
union all
select 'fisheries', count(*) from {{ ref('stg_fish_production') }} where measure is null or production_source is null or status is null or (value is null) <> (status in ('suppressed', 'missing')) having count(*) > 0
union all
select 'species', count(*) from {{ ref('species') }} where scientific_name is null or (yearbook_group is null and has_production) having count(*) > 0
