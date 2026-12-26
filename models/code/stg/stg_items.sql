with published as (
    select distinct 'QCL' as domain_code, "Item Code" as item_code, "Item Code (CPC)", "Item" as item_name from {{ ref('raw_production') }}
    union all
    select distinct 'PP', "Item Code", "Item Code (CPC)", "Item" from {{ ref('raw_producer_prices') }}
    union all
    select distinct 'TCL', "Item Code", "Item Code (CPC)", "Item" from {{ ref('raw_trade') }}
    union all
    select distinct 'FO', "Item Code", null, "Item" from {{ ref('raw_forestry') }}
),

items as (
    select
        item_code,
        any_value({{ unquote('Item Code (CPC)') }}) as cpc_code,
        any_value(item_name) as item_name,
        bool_or(domain_code = 'QCL') as has_production,
        bool_or(domain_code = 'PP') as has_producer_prices,
        bool_or(domain_code = 'TCL') as has_trade,
        bool_or(domain_code = 'FO') as has_forestry
    from published
    group by item_code
)

-- 品目をまとめた合計には、CPC コードの代わりに F で始まる FAO の番号が付く。林産物には CPC コードも合計の印も無い
select
    item_code,
    item_name,
    case when cpc_code not like 'F%' then cpc_code end as cpc_code,
    cpc_code like 'F%' as is_aggregate,
    has_production,
    has_producer_prices,
    has_trade,
    has_forestry
from items
