-- 国の名前は code.areas にそろえ、FAOSTAT に無い国・地域だけ FishStat の名前を使う。
-- ザンジバルの EAZ は ISO 3166-1 のコードではないので空にする
select
    "UN_Code" as m49_code,
    coalesce(a.area_name, "Name_En") as area_name,
    case when "UN_Code" = '896' then 'other' when "Name_En" like '%[former]' then 'former_country' else 'country' end as area_type,
    case when "UN_Code" <> '836' then "ISO3_Code" end as country_code,
    c."ISO2_Code" as iso2_code
from {{ ref('raw_countries') }} as c
left join {{ ref('areas') }} as a on a.m49_code = "UN_Code"
