-- uso só pedidos entregues e com data de entrega registrada
select
    pedido_id,
    date_diff('day', cast(comprado_em as date), cast(entregue_em as date)) as dias_entrega,
    -- positivo é atraso, negativo é entrega antes do prazo
    date_diff('day', previsto_para, cast(entregue_em as date))             as dias_atraso,
    cast(entregue_em as date) > previsto_para                              as atrasou
from {{ ref('stg_pedidos') }}
where status = 'delivered'
  and entregue_em is not null
