select * from {{ ref('stg_areas') }} order by area_code::int
