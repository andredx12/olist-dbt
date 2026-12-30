select produto_id, categoria, peso_g
from {{ ref('stg_produtos') }}
