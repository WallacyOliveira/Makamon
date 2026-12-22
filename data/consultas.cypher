// 1. Unicidade para evitar duplicados em reexecuções
CREATE CONSTRAINT makamon_id IF NOT EXISTS FOR (m:Makamon) REQUIRE m.id IS UNIQUE;
CREATE CONSTRAINT tipo_nome IF NOT EXISTS FOR (t:Tipo) REQUIRE t.nome IS UNIQUE;
CREATE CONSTRAINT golpe_nome IF NOT EXISTS FOR (g:Golpe) REQUIRE g.nome IS UNIQUE;

// 2. Carga dos nós Makamon, Tipos e Golpes
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/WallacyOliveira/Makamon/main/data/makamons.csv' AS row
WITH row WHERE row.id IS NOT NULL AND trim(row.id) <> ''

MERGE (m:Makamon {id: trim(row.id)})
SET m.nome = trim(row.nome),
    m.ordem = trim(row.ordem),
    m.classe = trim(row.classe),
    m.mecanica = trim(row.mecanica),
    m.observacoes = coalesce(trim(row.observacoes), ''),
    m.url_imagem = coalesce(trim(row.url_imagem), '')

FOREACH (t IN CASE WHEN row.tipo_primario IS NOT NULL AND trim(row.tipo_primario) <> '' THEN [trim(row.tipo_primario)] ELSE [] END |
  MERGE (tipo:Tipo {nome: t})
  MERGE (m)-[:TEM_TIPO {slot: 1}]->(tipo)
)
FOREACH (t IN CASE WHEN row.tipo_secundario IS NOT NULL AND trim(row.tipo_secundario) <> '' THEN [trim(row.tipo_secundario)] ELSE [] END |
  MERGE (tipo:Tipo {nome: t})
  MERGE (m)-[:TEM_TIPO {slot: 2}]->(tipo)
)
FOREACH (t IN CASE WHEN row.tipo_terciario IS NOT NULL AND trim(row.tipo_terciario) <> '' THEN [trim(row.tipo_terciario)] ELSE [] END |
  MERGE (tipo:Tipo {nome: t})
  MERGE (m)-[:TEM_TIPO {slot: 3}]->(tipo)
)

FOREACH (g IN CASE WHEN row.golpe_primario IS NOT NULL AND trim(row.golpe_primario) <> '' THEN [trim(row.golpe_primario)] ELSE [] END |
  MERGE (golpe:Golpe {nome: g})
  MERGE (m)-[:APRENDE {slot: 1}]->(golpe)
)
FOREACH (g IN CASE WHEN row.golpe_secundario IS NOT NULL AND trim(row.golpe_secundario) <> '' THEN [trim(row.golpe_secundario)] ELSE [] END |
  MERGE (golpe:Golpe {nome: g})
  MERGE (m)-[:APRENDE {slot: 2}]->(golpe)
)
FOREACH (g IN CASE WHEN row.golpe_terciario IS NOT NULL AND trim(row.golpe_terciario) <> '' THEN [trim(row.golpe_terciario)] ELSE [] END |
  MERGE (golpe:Golpe {nome: g})
  MERGE (m)-[:APRENDE {slot: 3}]->(golpe)
);

// 3. Conexões de evolução
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/WallacyOliveira/Makamon/main/data/makamons.csv' AS row
WITH row
WHERE row.id IS NOT NULL AND trim(row.id) <> ''
  AND row.evolui_para_id IS NOT NULL AND trim(row.evolui_para_id) <> ''
MATCH (origem:Makamon {id: trim(row.id)})
MATCH (destino:Makamon {id: trim(row.evolui_para_id)})
MERGE (origem)-[:EVOLUI_PARA]->(destino);

// 4. Consulta para brincar com o Miguel: ver as 4 linhas evolutivas
MATCH p = (m:Makamon)-[:EVOLUI_PARA*1..4]->(evo:Makamon)
RETURN p;

