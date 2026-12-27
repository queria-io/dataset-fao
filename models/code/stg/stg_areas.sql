-- 国の名前は統計によって違うことがあるので、更新日がいちばん新しい統計の名前にそろえる
with published as (
    select distinct 'QCL' as domain_code, "Area Code" as area_code, "Area Code (M49)", "Area" as area_name from {{ ref('raw_production') }}
    union all
    select distinct 'PP', "Area Code", "Area Code (M49)", "Area" from {{ ref('raw_producer_prices') }}
    union all
    select distinct 'TCL', "Area Code", "Area Code (M49)", "Area" from {{ ref('raw_trade') }}
    union all
    select distinct 'FO', "Area Code", "Area Code (M49)", "Area" from {{ ref('raw_forestry') }}
),

areas as (
    select
        area_code,
        any_value({{ unquote('Area Code (M49)') }}) as m49_code,
        max_by(area_name, left("DateUpdate", 10)) as area_name
    from published
    inner join {{ ref('raw_domains') }} on "DatasetCode" = domain_code
    group by area_code
)

-- 国の一覧に無いものは、世界・地域の合計と、本土・香港・マカオ・台湾を足した China
select
    area_code,
    area_name,
    case when "UN_Code" is null then 'aggregate' when "Name_En" like '%[former]' then 'former_country' else 'country' end as area_type,
    "ISO3_Code" as iso3_code,
    "ISO3_Code" as country_code,
    "ISO2_Code" as iso2_code,
    m49_code,
    "Continent_Group_En" as continent_name,
    "GeoRegion_Group_En" as region_name
from areas
left join {{ ref('raw_countries') }} on "UN_Code" = m49_code
