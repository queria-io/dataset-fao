select * from {{ ref('stg_species') }} order by species_code
