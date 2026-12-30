select
    product_id                                      as produto_id,
    coalesce(product_category_name, 'sem_categoria') as categoria,
    cast(product_weight_g as integer)               as peso_g
from {{ source('olist', 'produtos') }}
