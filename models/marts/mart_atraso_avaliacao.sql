with entregues as (
    select
        nota,
        case
            when dias_atraso <= 0 then '1. No prazo'
            when dias_atraso <= 3 then '2. Atraso de 1 a 3 dias'
            when dias_atraso <= 7 then '3. Atraso de 4 a 7 dias'
            else '4. Atraso de mais de 7 dias'
        end as faixa
    from {{ ref('fct_pedidos') }}
    where dias_atraso is not null
      and nota is not null
)

select
    faixa,
    count(*)                                        as pedidos,
    round(avg(nota), 2)                             as nota_media,
    round(100.0 * count(*) filter (nota = 1) / count(*), 1) as pct_nota_1
from entregues
group by faixa
