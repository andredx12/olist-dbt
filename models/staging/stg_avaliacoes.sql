select
    review_id                                  as avaliacao_id,
    order_id                                   as pedido_id,
    cast(review_score as integer)              as nota,
    cast(review_creation_date as timestamp)    as criada_em,
    cast(review_answer_timestamp as timestamp) as respondida_em
from {{ source('olist', 'avaliacoes') }}
