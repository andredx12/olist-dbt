select
    pedido_id,
    count(*)                    as itens,
    count(distinct vendedor_id) as vendedores,
    sum(preco)                  as valor_produtos,
    sum(frete)                  as valor_frete
from {{ ref('stg_itens') }}
group by pedido_id
