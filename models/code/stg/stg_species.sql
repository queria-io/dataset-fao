select
    "3A_Code" as species_code,
    "Name_En" as species_name,
    "Scientific_Name" as scientific_name,
    "ISSCAAP_Group_En" as species_group,
    case "Yearbook_Group_En"
        when 'Aquatic animals (Fish, crustaceans and molluscs, etc.)' then 'aquatic_animal'
        when 'Algae (Aquatic plants)' then 'algae'
        when 'Other aquatic animals & products' then 'other'
    end as yearbook_group,
    "CPC_Class_En" as cpc_class_name,
    "3A_Code" in (select species_code from {{ ref('stg_fish_production') }}) as has_production
from {{ ref('raw_species') }}
