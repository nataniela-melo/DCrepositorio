-- = (Igual) — Filtra registos com valor exato.
-- Produtos da categoria 'Eletrónica'
SELECT * FROM produtos WHERE categoria = 'Eletrónica';

-- <> ou != (Diferente) — Filtra registos que NÃO têm aquele valor.
-- Produtos que NÃO são da categoria 'Eletrónica'

SELECT * FROM produtos WHERE categoria <> 'Eletrónica';

-- > (Maior), < (Menor), >= (Maior ou igual), <= (Menor ou igual) — Comparações numéricas ou de datas.
-- Produtos com preço superior a 100
SELECT * FROM produtos WHERE preco > 100;

-- Produtos com stock menor ou igual a 5
SELECT * FROM produtos WHERE stock <= 5;
2. Operadores Lógicos (Combinação de Condições)

-- AND — Todas as condições têm de ser verdadeiras
-- Produtos da categoria 'Eletrónica' E com preço menor que 500
SELECT * FROM produtos 
WHERE categoria = 'Eletrónica' AND preco < 500;


--OR — Pelo menos uma das condições tem de ser verdadeira.
-- Produtos da categoria 'Eletrónica' OU da categoria 'Informática'
SELECT * FROM produtos 
WHERE categoria = 'Eletrónica' OR categoria = 'Informática';

-- NOT — Inverte o resultado da condição.
-- Produtos que NÃO estão ativos

SELECT * FROM produtos WHERE NOT ativo;

-- Equivalente a: WHERE ativo = false
-- Combinação com parênteses (importante!) — O AND tem prioridade sobre o OR. Use parênteses para controlar a lógica.
-- Produtos (da categoria 'Eletrónica' OU 'Informática') E com preço < 500

SELECT * FROM produtos 
WHERE (categoria = 'Eletrónica' OR categoria = 'Informática') 
  AND preco < 500;

-- Operadores de Intervalo e Listas
--BETWEEN ... AND ... — Verifica se um valor está dentro de um intervalo (inclusive).


-- Produtos com preço entre 100 e 500
SELECT * FROM produtos WHERE preco BETWEEN 100 AND 500;

-- Produtos com stock entre 10 e 20
SELECT * FROM produtos WHERE stock BETWEEN 10 AND 20;

-- IN (...) — Verifica se o valor está numa lista de valores.
-- Produtos de várias categorias específicas

SELECT * FROM produtos 
WHERE categoria IN ('Eletrónica', 'Informática', 'Acessórios');


-- NOT IN (...) — Verifica se o valor NÃO está na lista.
-- Produtos que NÃO são dessas categorias

SELECT * FROM produtos 
WHERE categoria NOT IN ('Eletrónica', 'Informática');

-- Operadores de Padrão (Texto)
-- LIKE — Pesquisa por padrões de texto. Usa % (qualquer sequência de caracteres) e _ (um único caractere).

-- Produtos cujo nome começa por 'Teclado'
SELECT * FROM produtos WHERE nome LIKE 'Teclado%';

-- Produtos cujo nome termina em 'USB'
SELECT * FROM produtos WHERE nome LIKE '%USB';

-- Produtos cujo nome contém 'Pro' em qualquer posição
SELECT * FROM produtos WHERE nome LIKE '%Pro%';

-- Produtos cujo nome tem exatamente 5 caracteres
SELECT * FROM produtos WHERE nome LIKE '_____';

--NOT LIKE — Inverte a pesquisa por padrão.
-- Produtos cujo nome NÃO contém 'Pro'

SELECT * FROM produtos WHERE nome NOT LIKE '%Pro%';
-- Operadores de Nulos

-- IS NULL — Verifica se o valor é nulo (vazio).
-- Produtos sem categoria definida

SELECT * FROM produtos WHERE categoria IS NULL;

--IS NOT NULL — Verifica se o valor NÃO é nulo.
-- Produtos que têm categoria definida

SELECT * FROM produtos WHERE categoria IS NOT NULL;

-- Atenção: Nunca use = NULL ou <> NULL. O SQL não funciona assim; tem de ser sempre IS NULL ou IS NOT NULL.

-- Operador de Existência (Subconsultas)
--EXISTS — Verifica se uma subconsulta retorna algum resultado (verdadeiro/falso).


-- Produtos que têm pelo menos uma venda registada (tabela 'vendas')
SELECT * FROM produtos p
WHERE EXISTS (
    SELECT 1 FROM vendas v WHERE v.produto_id = p.id
);
--NOT EXISTS — Inverte a verificação.


-- Produtos que nunca foram vendidos
SELECT * FROM produtos p
WHERE NOT EXISTS (
    SELECT 1 FROM vendas v WHERE v.produto_id = p.id
);


-- Operadores de Conjuntos (Combinam resultados de SELECTs)
-- UNION — Junta os resultados de duas consultas, removendo duplicados.


-- Produtos caros (preço > 1000) OU com stock zero
SELECT nome FROM produtos WHERE preco > 1000
UNION
SELECT nome FROM produtos WHERE stock = 0;
-- UNION ALL — Junta os resultados mantendo duplicados (mais rápido).


SELECT nome FROM produtos WHERE preco > 1000
UNION ALL
SELECT nome FROM produtos WHERE stock = 0;
--INTERSECT — Retorna apenas os registos que existem em ambas as consultas.


-- Produtos que são caros E têm stock zero
SELECT nome FROM produtos WHERE preco > 1000
INTERSECT
SELECT nome FROM produtos WHERE stock = 0;
-- EXCEPT (ou MINUS em Oracle) — Retorna os registos da primeira consulta que não existem na segunda.


