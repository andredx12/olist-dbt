# Olist com dbt e DuckDB

[![dbt build](https://github.com/andredx12/olist-dbt/actions/workflows/dbt.yml/badge.svg)](https://github.com/andredx12/olist-dbt/actions/workflows/dbt.yml)

Projeto de modelagem de dados com dbt sobre os 99.441 pedidos públicos da Olist, de 2016 a 2018. Os CSVs passam por três camadas, com 53 testes de qualidade, e terminam em tabelas prontas para análise.

**Pergunta principal:** quanto o atraso na entrega pesa na nota do cliente?

![Nota média por faixa de atraso](figuras/atraso_avaliacao.png)

## O que os dados mostram

- **Atraso e nota baixa andam juntos.** Pedidos no prazo têm nota média 4,29. Com mais de 7 dias de atraso, a média cai para 1,70 e 70% dos clientes dão nota 1.
- **Só 6,8% dos pedidos atrasaram**, porque o prazo prometido é folgado: metade das entregas chega 12 dias ou mais antes do previsto.
- **O prazo depende muito do estado.** São 8,7 dias em média em SP e 23,7 no Pará.
- **Quase ninguém volta.** Só 3% dos 93.358 clientes compraram mais de uma vez, e eles respondem por 5,5% do faturamento.

A relação entre atraso e nota é uma associação. Os dados não provam que o atraso é a única causa da nota baixa.

![Faturamento mensal](figuras/faturamento_mensal.png)

## Camadas

```mermaid
flowchart LR
    A[CSVs da Olist] --> B[staging<br/>nomes e tipos]
    B --> C[intermediate<br/>uma linha por pedido]
    C --> D[marts<br/>fatos, dimensões e métricas]
```

| Camada | O que faz | Modelos |
|---|---|---|
| staging | Renomeia e converte tipos, sem regra de negócio | 7 |
| intermediate | Soma itens e pagamentos, escolhe a avaliação e calcula o atraso | 4 |
| marts | `fct_pedidos`, `fct_itens`, 3 dimensões e 2 tabelas de métricas | 7 |

## Decisões de modelagem

**Agregar antes de juntar.** Um pedido pode ter vários itens e vários pagamentos. Juntar as duas tabelas direto multiplicaria as linhas e inflaria o faturamento. Por isso somo cada uma por pedido na camada intermediate.

**Cliente é o `customer_unique_id`.** A Olist gera um `customer_id` novo a cada pedido. Usar ele faria parecer que nenhum cliente voltou.

**Uma nota por pedido.** 547 pedidos têm mais de uma avaliação. Fico com a da resposta mais recente.

**Atraso contado em dias, não em horas.** O prazo da Olist é uma data, então entregar em qualquer hora do dia combinado conta como no prazo.

## Testes

Além de chaves únicas, nulos, valores aceitos e relacionamentos, escrevi testes para as regras do projeto:

| Teste | O que garante | Resultado |
|---|---|---|
| `faturamento_bate_com_a_fonte` | Nenhum join duplicou ou perdeu valor | passa |
| `item_unico_por_pedido` | Uma linha por item | passa |
| `entrega_nao_vem_antes_da_compra` | Datas coerentes | passa |
| `pagamento_bate_com_itens` | Valor pago fecha com itens e frete | aviso em 324 pedidos |
| `entregue_tem_data` | Pedido entregue tem data de entrega | aviso em 8 pedidos |

Os dois avisos são problemas que já vêm da fonte. Deixei como aviso para continuarem visíveis sem travar a execução.

## Como rodar

**No Kaggle:** abra o [notebook](notebooks/olist-dbt.ipynb), anexe o dataset [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), ligue a internet e rode tudo.

**No computador** (Python 3.10 a 3.13):

```bash
git clone https://github.com/andredx12/olist-dbt.git
cd olist-dbt
pip install -r requirements.txt
# coloque os CSVs da Olist em data/raw
dbt build --profiles-dir .
```

Para ver a documentação e o grafo dos modelos:

```bash
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

## Tecnologias

dbt, DuckDB, SQL, Python, Matplotlib e GitHub Actions.

## Dados

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), licença CC BY-NC-SA 4.0. Os CSVs não ficam neste repositório.

## Autor

**André Quintino**, estudante de Engenharia de Software na UMC.

[LinkedIn](https://www.linkedin.com/in/andre-quintino-dev) · [GitHub](https://github.com/andredx12) · [Kaggle](https://www.kaggle.com/andeklekkdk)
