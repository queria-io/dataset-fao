{# FAO の印を読める語に変える。知らない印は空になり、tests/no_null_columns.sql が止める #}
{% macro status() %}
    case
        when "Flag" = 'L' then 'not_collected'
        when "Flag" = 'X' and "Note" = 'Unofficial figure' then 'unofficial'
        when "Flag" = 'X' and "Note" = 'Estimated data using trading partners database' then 'partner_estimate'
        when "Flag" = 'X' and "Note" is null then 'external'
        when "Note" is not null then null
        else case "Flag"
            when 'A' then 'official'
            when 'E' then 'estimated'
            when 'I' then 'imputed'
            when 'M' then 'missing'
            when 'B' then 'series_break'
        end
    end as status
{% endmacro %}

{# SDMX の印を読める語に変える。林産物と FishStat で使う #}
{% macro observation_status(flag) %}
    case {{ flag }}
        when 'A' then 'official'
        when 'E' then 'estimated'
        when 'I' then 'imputed'
        when 'F' then 'forecast'
        when 'P' then 'provisional'
        when 'X' then 'external'
        when 'N' then 'negligible'
        when 'Q' then 'suppressed'
        when 'O' then 'missing'
    end
{% endmacro %}

{% macro keys() %}
    "Item Code" as item_code,
    "Item" as item_name,
    "Area Code" as area_code,
    "Year"::int as year
{% endmacro %}

{# M49 コードと CPC コードの先頭には、表計算ソフトのための ' が付く #}
{% macro unquote(column) %}nullif(ltrim("{{ column }}", ''''), ''){% endmacro %}

{# 国の列。area_code で国の一覧と結合する #}
{% macro area_columns() %}
    v.area_code,
    a.area_name,
    a.area_type,
    a.iso3_code,
    a.iso2_code
{% endmacro %}

{% macro value_of(measure, unit=none) %}max(value) filter (measure = '{{ measure }}'{% if unit %} and unit = '{{ unit }}'{% endif %}){% endmacro %}

{% macro status_of(measure) %}max(status) filter (measure = '{{ measure }}'){% endmacro %}

{% macro total_of(measure, unit) %}sum(value) filter (measure = '{{ measure }}' and unit = '{{ unit }}'){% endmacro %}
