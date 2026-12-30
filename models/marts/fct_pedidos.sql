select
    p.pedido_id,
    c.cliente_id,
    c.uf                           as uf_cliente,
    p.status,
    cast(p.comprado_em as date)    as data_compra,
    coalesce(i.itens, 0)           as itens,
    coalesce(i.valor_produtos, 0)  as valor_produtos,
    coalesce(i.valor_frete, 0)     as valor_frete,
    coalesce(g.valor_pago, 0)      as valor_pago,
    g.forma_principal,
    g.parcelas,
    e.dias_entrega,
    e.dias_atraso,
    e.atrasou,
    a.nota
from {{ ref('stg_pedidos') }} p
join {{ ref('stg_clientes') }} c using (cliente_pedido_id)
left join {{ ref('int_itens_por_pedido') }} i using (pedido_id)
left join {{ ref('int_pagamentos_por_pedido') }} g using (pedido_id)
left join {{ ref('int_entregas') }} e using (pedido_id)
left join {{ ref('int_avaliacao_por_pedido') }} a using (pedido_id)
