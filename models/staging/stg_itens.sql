select
    order_id                              as pedido_id,
    cast(order_item_id as integer)        as item_numero,
    product_id                            as produto_id,
    seller_id                             as vendedor_id,
    cast(price as decimal(12, 2))         as preco,
    cast(freight_value as decimal(12, 2)) as frete
from {{ source('olist', 'itens') }}
