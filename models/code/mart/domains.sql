select * from {{ ref('stg_domains') }} order by domain_code
