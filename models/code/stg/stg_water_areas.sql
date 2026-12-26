select
    "Code" as water_area_code,
    "Name_En" as water_area_name,
    "Ocean_Group_En" as ocean_name,
    "InlandMarine_Group_En" = 'Inland waters' as is_inland
from {{ ref('raw_water_areas') }}
