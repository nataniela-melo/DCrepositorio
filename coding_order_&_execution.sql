--No SQL temos uma ordenação de codigo das queries, que é a seguinte:
/*1.SELECT DISTINCT TOP 2
        coluna1,
        SUM(coluna2) AS total_coluna2
  2.FROM  nome_tabela
  3.WHERE coluna = 10
  4.GROUP BY coluna1
  5.HAVING SUM(coluna2) > 100
  6.ORDER BY total_coluna1 DESC
SE ESTA ORDEM NÃO FOR RESPEITADA, A QUERY NÃO FUNCIONARÁ CORRETAMENTE.*/

--Também temos a oredem de execução das queries, que é a seguinte:
/*1.FROM  nome_tabela
  2.WHERE coluna = 10
  3.GROUP BY coluna1
  4.HAVING SUM(coluna2) > 100
  5.SELECT DISTINCT TOP 2
        coluna1,
        SUM(coluna2) AS total_coluna2
  6.ORDER BY total_coluna1 DESC */
