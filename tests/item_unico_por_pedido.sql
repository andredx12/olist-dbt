select pedido_id, item_numero
from {{ ref('fct_itens') }}
group by all
having count(*) > 1
