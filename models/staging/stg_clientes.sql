-- a Olist gera um customer_id por pedido, quem identifica a pessoa é o customer_unique_id
select
    customer_id        as cliente_pedido_id,
    customer_unique_id as cliente_id,
    customer_city      as cidade,
    customer_state     as uf
from {{ source('olist', 'clientes') }}
