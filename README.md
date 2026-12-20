# Makamon
Jogo do Miguel

# Makamon — Banco de Dados em Grafos (Neo4j)

Projeto criado para catalogar os desenhos e ideias do jogo **Makamon** (inventado pelo meu filho de 10 anos) e, ao mesmo tempo, praticar **modelagem em grafos** e **Cypher** usando **Neo4j Aura**.

As imagens originais ficam guardadas no **Google Drive**, enquanto este repositório concentra apenas os dados estruturados, a documentação e os scripts de consulta.

## Estrutura do Repositório

```text
makamon/
├── data/
│   ├── makamons.csv        # Base de dados dos desenhos (com link para o Drive)
│   ├── consultas.cypher    # Scripts de carga (LOAD CSV + MERGE) e consultas
│   ├── Modelo.PNG          # Print do modelo do grafo no Neo4j
│   └── Resultado.PNG       # Print de uma consulta de exemplo
├── docs/
│   └── ficha-makamon.md    # Histórias, ideias soltas e observações do criador
└── README.md
