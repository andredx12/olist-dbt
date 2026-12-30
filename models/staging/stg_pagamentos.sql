select
    order_id                              as pedido_id,
    cast(payment_sequential as integer)   as sequencia,
    payment_type                          as tipo,
    cast(payment_installments as integer) as parcelas,
    cast(payment_value as decimal(12, 2)) as valor
from {{ source('olist', 'pagamentos') }}
