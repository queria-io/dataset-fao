-- 国の名前は code.areas にそろえ、FAOSTAT に無い国・地域だけ FishStat の名前を使う
with v as (
    select
        species_code,
        m49_code,
        water_area_code,
        production_source,
        year,
        {{ value_of('production') }} as production_t,
        {{ value_of('number') }} as production_head,
        max(status) filter (measure in ('production', 'number')) as production_status,
        {{ value_of('value') }} as value_usd,
        {{ status_of('value') }} as value_status
    from {{ ref('stg_fish_production') }}
    group by all
)

select
    v.species_code,
    s.species_name,
    s.scientific_name,
    v.m49_code,
    coalesce(a.area_name, c.area_name) as area_name,
    c.area_type,
    c.iso3_code,
    c.iso3_code as country_code,
    c.iso2_code,
    v.water_area_code,
    w.water_area_name,
    v.production_source,
    v.year,
    v.production_t,
    v.production_head,
    v.production_status,
    v.value_usd,
    v.value_status,
    'https://www.fao.org/fishery/en/collection/' || if(v.production_source = 'capture', 'capture', 'aquaculture') as source_url
from v
inner join {{ ref('stg_species') }} as s using (species_code)
inner join {{ ref('stg_fishing_countries') }} as c using (m49_code)
left join {{ ref('areas') }} as a using (m49_code)
inner join {{ ref('stg_water_areas') }} as w using (water_area_code)
order by v.species_code, v.m49_code, v.production_source, v.water_area_code, v.year
