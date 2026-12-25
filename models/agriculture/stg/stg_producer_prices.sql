select
    {{ keys() }},
    case "Element"
        when 'Producer Price (LCU/tonne)' then 'lcu'
        when 'Producer Price (SLC/tonne)' then 'slc'
        when 'Producer Price (USD/tonne)' then 'usd'
        when 'Producer Price Index (2014-2016 = 100)' then 'index'
    end as measure,
    -- 7001〜7012 が 1〜12 月、7021 が年
    case when "Months Code" between '7001' and '7012' then "Months Code"::int - 7000 end as month,
    "Months Code" = '7021' as is_annual,
    "Value"::double as value,
    {{ status() }}
from (select *, null::varchar as "Note" from {{ ref('raw_producer_prices') }})
