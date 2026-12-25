-- 知らない項目・単位・印が届いたら、空のまま公開せずに止める
select 'production' as table_name, count(*) as n from {{ ref('stg_production') }} where measure is null or unit is null or status is null or (value is null) <> (status = 'missing') having count(*) > 0
union all
select 'producer_prices', count(*) from {{ ref('stg_producer_prices') }} where measure is null or status is null or value is null or (month is null) <> is_annual or (not is_annual and measure <> 'lcu') having count(*) > 0
union all
select 'trade', count(*) from {{ ref('stg_trade') }} where measure is null or unit is null or status is null or value is null having count(*) > 0
