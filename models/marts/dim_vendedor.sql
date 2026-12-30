select vendedor_id, cidade, uf
from {{ ref('stg_vendedores') }}
