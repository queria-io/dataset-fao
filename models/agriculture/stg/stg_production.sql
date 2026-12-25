-- 頭数と卵の数は 1,000 単位と 1 単位の行があるので、1 単位にそろえる
select
    {{ keys() }},
    {{ unquote('Item Code (CPC)') }} as cpc_code,
    case "Element"
        when 'Area harvested' then 'area_harvested'
        when 'Production' then 'production'
        when 'Yield' then 'yield'
        when 'Yield/Carcass Weight' then 'yield'
        when 'Stocks' then 'stocks'
        when 'Producing Animals/Slaughtered' then 'producing_animals'
        when 'Laying' then 'laying_animals'
        when 'Milk Animals' then 'milk_animals'
    end as measure,
    case "Unit"
        when 't' then 't'
        when 'ha' then 'ha'
        when 'kg/ha' then 'kg_per_ha'
        when 'An' then 'head'
        when '1000 An' then 'head'
        when 'No' then 'hives'
        when '1000 No' then 'eggs'
        when 'kg/An' then 'kg_per_head'
        when 'g/An' then 'kg_per_head'
        when 'No/An' then 'eggs_per_head'
    end as unit,
    ("Value"::decimal(24, 6) * case "Unit" when '1000 An' then 1000 when '1000 No' then 1000 when 'g/An' then 0.001 else 1 end)::double as value,
    {{ status() }}
from {{ ref('raw_production') }}
