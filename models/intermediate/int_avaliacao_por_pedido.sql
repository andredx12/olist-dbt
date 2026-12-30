-- alguns pedidos têm mais de uma avaliação, fico com a última resposta
select
    pedido_id,
    nota
from {{ ref('stg_avaliacoes') }}
qualify row_number() over (
    partition by pedido_id
    order by respondida_em desc, avaliacao_id
) = 1
