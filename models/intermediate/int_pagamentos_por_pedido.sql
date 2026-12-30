select
    pedido_id,
    sum(valor)            as valor_pago,
    max(parcelas)         as parcelas,
    -- considero principal a forma que pagou a maior parte do pedido
    arg_max(tipo, valor)  as forma_principal
from {{ ref('stg_pagamentos') }}
group by pedido_id
