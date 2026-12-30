select
    i.pedido_id,
    i.item_numero,
    i.produto_id,
    i.vendedor_id,
    cast(p.comprado_em as date) as data_compra,
    p.status,
    i.preco,
    i.frete
from {{ ref('stg_itens') }} i
join {{ ref('stg_pedidos') }} p using (pedido_id)
