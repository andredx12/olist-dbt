-- comparo os totais: se eu multiplicar ou perder linhas em um join, eles deixam de bater
with fonte as (
    select sum(preco) as total from {{ ref('stg_itens') }}
),

mart as (
    select sum(valor_produtos) as total from {{ ref('fct_pedidos') }}
)

select fonte.total as fonte, mart.total as mart
from fonte cross join mart
where fonte.total <> mart.total
