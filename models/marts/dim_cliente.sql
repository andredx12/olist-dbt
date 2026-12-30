with pedidos as (
    select * from {{ ref('fct_pedidos') }}
    where status = 'delivered'
),

referencia as (
    select max(data_compra) as hoje from pedidos
)

-- calculo recência, frequência e valor por pessoa, contando só pedidos entregues
select
    cliente_id,
    arg_max(uf_cliente, data_compra)                as uf,
    min(data_compra)                                as primeira_compra,
    max(data_compra)                                as ultima_compra,
    date_diff('day', max(data_compra), any_value(hoje)) as recencia_dias,
    count(*)                                        as frequencia,
    sum(valor_produtos)                             as valor_total,
    count(*) > 1                                    as recorrente
from pedidos
cross join referencia
group by cliente_id
