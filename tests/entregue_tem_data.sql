-- deixo como aviso: são pedidos com status entregue que vieram sem a data de entrega
{{ config(severity = 'warn') }}

select pedido_id
from {{ ref('stg_pedidos') }}
where status = 'delivered'
  and entregue_em is null
