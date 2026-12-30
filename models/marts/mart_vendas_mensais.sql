select
    cast(date_trunc('month', data_compra) as date)  as mes,
    count(*)                                        as pedidos,
    sum(valor_produtos)                             as faturamento,
    round(sum(valor_produtos) / count(*), 2)        as ticket_medio,
    round(100 * avg(cast(atrasou as integer)), 1)   as pct_atraso
from {{ ref('fct_pedidos') }}
where status = 'delivered'
group by 1
