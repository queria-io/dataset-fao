select
    *,
    species_code in (select species_code from {{ ref('stg_fish_production') }}) as has_production
from {{ ref('stg_species') }}
order by species_code
