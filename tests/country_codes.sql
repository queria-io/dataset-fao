-- 国に ISO のコードが付いているか、国でない行にコードが付いていないか、同じコードの国が 2 つ無いか。
-- 新しい国で止まったら、pipelines/fishstat.py の URL を新しいバージョンに変える。
-- 地域の合計は、FAO の国コードが 351（China）、265〜269（域内の取引を除く合計）、5000 以上
select area_code, area_name, 'code' as problem from {{ ref('areas') }}
where (area_type = 'country') <> (country_code is not null and iso2_code is not null) and area_type <> 'former_country'
union all
select area_code, area_name, 'type' from {{ ref('areas') }}
where (area_type = 'aggregate') <> (area_code::int >= 5000 or area_code in ('351', '261', '265', '266', '268', '269'))
union all
select any_value(area_code), string_agg(area_name, ', '), 'duplicate' from {{ ref('areas') }} where country_code is not null group by country_code having count(*) > 1
