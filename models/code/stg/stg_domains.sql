select
    "DatasetCode" as domain_code,
    "DatasetName" as domain_name,
    left("DateUpdate", 10)::date as updated_date,
    'https://www.fao.org/faostat/en/#data/' || "DatasetCode" as source_url
from {{ ref('raw_domains') }}
