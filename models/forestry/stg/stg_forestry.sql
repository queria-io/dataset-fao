-- 丸太は伐採量（Removals quantity）、ほかは生産量（Production）で届く。同じ品目に両方は無い。金額は 1,000 米ドル単位
select
    {{ keys() }},
    case "Element"
        when 'Production' then 'production'
        when 'Removals quantity' then 'production'
        when 'Import quantity' then 'import_quantity'
        when 'Export quantity' then 'export_quantity'
        when 'Import value' then 'import_value'
        when 'Export value' then 'export_value'
    end as measure,
    case "Unit" when 'm3' then 'm3' when 't' then 't' when '1000 USD' then 'usd' end as unit,
    ("Value"::decimal(24, 6) * case "Unit" when '1000 USD' then 1000 else 1 end)::double as value,
    case when "Note" is null then {{ observation_status('"Flag"') }} end as status
from {{ ref('raw_forestry') }}
