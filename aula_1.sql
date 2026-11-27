--AULA BASICA DE SQL, ESTRUTURA BASICA DAS QUERYS


/* 1. SELECT NORMAL:

SELECT
	first_name,
	coutry,
	score
FROM custumers

2. FILTRANDO VALORES COM WHERE:

SELECT *
FROM costumers
WHERE score != 0

3. ORDENANDO POR ASC OU DESC COM ORDER BY:

SELECT
	country,
	score
FROM customers
ORDER BY country ASC, score DESC

4. AGRUPANDO RESULTADOS COM GROUP BY:

SELECT
	country,
	first_name,
	SUM(score) AS total_score
FROM customers
GROUP BY country, first_name 

5. HAVING AGREGATION

SELECT 
	country,
	AVG(score) AS avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG (score)>430


6. BUSCANDO VALORES DISTINTOS

SELECT DISTINCT
	coutry
FROM customers 

7. BUSCANDO NUMERO FIXO DE REGISTROS RESENTES

SELECT TOP 3 *
FROM orders 
ORDER BY order_date DESC
*/
