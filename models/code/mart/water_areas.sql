select * from {{ ref('stg_water_areas') }} order by water_area_code
