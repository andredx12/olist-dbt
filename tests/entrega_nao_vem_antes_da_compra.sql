select pedido_id, dias_entrega
from {{ ref('fct_pedidos') }}
where dias_entrega < 0
