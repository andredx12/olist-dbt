select
    seller_id    as vendedor_id,
    seller_city  as cidade,
    seller_state as uf
from {{ source('olist', 'vendedores') }}
