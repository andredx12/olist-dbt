# Olist com dbt e DuckDB

[![dbt build](https://github.com/andredx12/olist-dbt/actions/workflows/dbt.yml/badge.svg)](https://github.com/andredx12/olist-dbt/actions/workflows/dbt.yml)

Neste projeto eu modelei com dbt os 99.441 pedidos públicos da Olist, de 2016 a 2018. Organizei os CSVs em três camadas, com 53 testes de qualidade, até chegar em tabelas prontas para análise.

**A pergunta que eu quis responder:** quanto o atraso na entrega pesa na nota do cliente?

![Nota média por faixa de atraso](figuras/atraso_avaliacao.png)

## O que eu encontrei

- **Vi que atraso e nota baixa andam juntos.** Pedidos no prazo têm nota média 4,29. Com mais de 7 dias de atraso, a média cai para 1,70 e 70% dos clientes dão nota 1.
- **Contei só 6,8% de pedidos atrasados**. O prazo prometido é folgado: metade das entregas chega 12 dias ou mais antes do previsto.
- **Notei que o prazo depende muito do estado.** São 8,7 dias em média em SP e 23,7 no Pará.
- **Descobri que quase ninguém volta.** Só 3% dos 93.358 clientes compraram mais de uma vez, e eles respondem por 5,5% do faturamento.

Trato a relação entre atraso e nota como associação. Com esses dados não consigo provar que o atraso é a única causa da nota baixa.

![Faturamento mensal](figuras/faturamento_mensal.png)

## Como organizei as camadas

```mermaid
flowchart LR
    A[CSVs da Olist] --> B[staging<br/>nomes e tipos]
    B --> C[intermediate<br/>uma linha por pedido]
    C --> D[marts<br/>fatos, dimensões e métricas]
```

| Camada | O que faço nela | Modelos |
|---|---|---|
| staging | Renomeio colunas e converto tipos, sem regra de negócio | 7 |
| intermediate | Somo itens e pagamentos, escolho a avaliação e calculo o atraso | 4 |
| marts | Monto `fct_pedidos`, `fct_itens`, 3 dimensões e 2 tabelas de métricas | 7 |

## Decisões que tomei

**Agreguei antes de juntar.** Um pedido pode ter vários itens e vários pagamentos. Se eu juntasse as duas tabelas direto, multiplicaria as linhas e inflaria o faturamento. Por isso somo cada uma por pedido na camada intermediate.

**Usei o `customer_unique_id` como cliente.** A Olist gera um `customer_id` novo a cada pedido. Se eu usasse ele, pareceria que nenhum cliente voltou.

**Deixei uma nota por pedido.** Encontrei 547 pedidos com mais de uma avaliação e fico com a da resposta mais recente.

**Contei o atraso em dias, não em horas.** O prazo da Olist é uma data, então considerei no prazo qualquer entrega feita no dia combinado.

## Como eu testei

Além de chaves únicas, nulos, valores aceitos e relacionamentos, escrevi testes para as minhas próprias regras:

| Teste | O que eu garanto | Resultado |
|---|---|---|
| `faturamento_bate_com_a_fonte` | Não dupliquei nem perdi valor nos joins | passa |
| `item_unico_por_pedido` | Uma linha por item | passa |
| `entrega_nao_vem_antes_da_compra` | Datas coerentes | passa |
| `pagamento_bate_com_itens` | Valor pago fecha com itens e frete | aviso em 324 pedidos |
| `entregue_tem_data` | Pedido entregue tem data de entrega | aviso em 8 pedidos |

Os dois avisos são problemas que já recebi assim da fonte. Deixei como aviso para continuarem visíveis sem travar a execução.

## Como rodar o meu projeto

**No Kaggle:** deixei o [notebook público](https://www.kaggle.com/code/andeklekkdk/olist-com-dbt-e-duckdb), já com o dataset anexado. É só abrir, clicar em **Copy & Edit** e rodar tudo com a internet ligada.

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

## Tecnologias que usei

dbt, DuckDB, SQL, Python, Matplotlib e GitHub Actions.

## De onde tirei os dados

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), licença CC BY-NC-SA 4.0. Não subi os CSVs neste repositório.

## Sobre mim

Sou o **André Quintino**, estudante de Engenharia de Software na UMC.

[LinkedIn](https://www.linkedin.com/in/andre-quintino-dev) · [GitHub](https://github.com/andredx12) · [Kaggle](https://www.kaggle.com/andeklekkdk)
