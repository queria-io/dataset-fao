-- 頭数は 1,000 頭単位と 1 頭単位の行がある。金額は 1,000 米ドル単位で届く
select
    {{ keys() }},
    {{ unquote('Item Code (CPC)') }} as cpc_code,
    case "Element"
        when 'Import quantity' then 'import_quantity'
        when 'Export quantity' then 'export_quantity'
        when 'Import value' then 'import_value'
        when 'Import value (2014-2016 prices)' then 'import_value_constant'
        when 'Export value' then 'export_value'
        when 'Export value (2014-2016 prices)' then 'export_value_constant'
    end as measure,
    case "Unit" when 't' then 't' when 'An' then 'head' when '1000 An' then 'head' when 'No' then 'head' when '1000 USD' then 'usd' end as unit,
    ("Value"::decimal(24, 6) * case "Unit" when '1000 An' then 1000 when '1000 USD' then 1000 else 1 end)::double as value,
    {{ status() }}
from {{ ref('raw_trade') }}
