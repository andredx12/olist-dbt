-- deixo como aviso: a própria fonte tem pedidos em que o valor pago não fecha com os itens
{{ config(severity = 'warn') }}

select pedido_id, valor_produtos + valor_frete as valor_itens, valor_pago
from {{ ref('fct_pedidos') }}
where itens > 0
  and abs(valor_produtos + valor_frete - valor_pago) > 0.05
