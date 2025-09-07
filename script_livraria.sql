-- 1 - Definição de Schema e Criação de Tabelas
-- Tabela Clientes
CREATE OR REPLACE TABLE `t1engenhariadados.Livraria_DevSaber_1_6.Clientes` (
  id_cliente INT64,
  nome_cliente STRING,
  email_cliente STRING,
  estado_cliente STRING
);
-- Tabela Produtos
CREATE OR REPLACE TABLE `t1engenhariadados.Livraria_DevSaber_1_6.Produtos` (
  id_produto INT64,
  nome_produto STRING,
  categoria_produto STRING,
  preco_produto NUMERIC -- Ou FLOAT64
);
-- Tabela Vendas
CREATE OR REPLACE TABLE `t1engenhariadados.Livraria_DevSaber_1_6.Vendas`
(
  id_venda INT64,
  id_cliente INT64,
  id_produto INT64,
  data_venda DATE,
  quantidade INT64,
  preco_unitario_na_venda NUMERIC
)
PARTITION BY DATE_TRUNC(data_venda, MONTH) -- Particiona por Mês
CLUSTER BY id_cliente, id_produto; -- Clusteriza pelas chaves estrangeiras 

-- 2 - Ingestão de dados únicos em cada uma das tabelas
-- Tabela Clientes
INSERT INTO `t1engenhariadados.Livraria_DevSaber_1_6.Clientes` (id_cliente, nome_cliente, email_cliente, estado_cliente)
VALUES
(1, 'Ana Silva', 'ana.s@email.com', 'SP'),
(2, 'Bruno Costa', 'b.costa@email.com', 'RJ'),
(3, 'Carla Dias', 'carla.d@email.com', 'SP'),
(4, 'Daniel Souza', 'daniel.s@email.com', 'MG');

-- Tabela Produtos
INSERT INTO `t1engenhariadados.Livraria_DevSaber_1_6.Produtos` (id_produto, nome_produto, categoria_produto, preco_produto)
VALUES
(1, 'Fundamentos de SQL', 'Dados', 60.00),
(2, 'Duna', 'Ficção Científica', 80.50),
(3, 'Python para Dados', 'Programação', 75.00),
(4, 'O Guia do Mochileiro', 'Ficção Científica', 42.00);

-- Tabela Vendas
INSERT INTO `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` (id_venda, id_cliente, id_produto, data_venda, quantidade, preco_unitario_na_venda)
VALUES
(1, 1, 1, '2024-01-15', 1, 60.00),
(2, 2, 2, '2024-01-18', 1, 80.50),
(3, 3, 3, '2024-02-02', 2, 75.00),
(4, 1, 2, '2024-02-10', 1, 80.50),
(5, 4, 1, '2024-02-20', 1, 60.00),
(6, 2, 4, '2024-03-05', 1, 42.00);

-- Consultas Criadas
-- 1.	Nome da Consulta: total_vendas_estado_1_6
-- Descrição: Busca o faturamento total de vendas por estado.
SELECT 
estado_cliente, 
SUM(valor_total_venda) AS total_vendas_estado
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas_Completas`
GROUP BY estado_cliente
ORDER BY total_vendas_estado

-- 2.	Nome da Consulta: clientes_que_mais_gastaram_1_6
-- Descrição: Busca o total gasto por cliente, ordenando do maior gasto para o menor gasto.
SELECT
  c.nome_cliente,
  SUM(v.quantidade * v.preco_unitario_na_venda) AS total_gasto
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` AS v
JOIN `t1engenhariadados.Livraria_DevSaber_1_6.Clientes` AS c
ON v.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY total_gasto DESC;

-- 3.	Nome da Consulta: vendas_por_categoria_1_6
-- Descrição: Traz a quantidade total de vendas agrupado pela categoria do produto.
SELECT
  p.categoria_produto,
  SUM(v.quantidade) AS total_vendas
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` AS v
JOIN `t1engenhariadados.Livraria_DevSaber_1_6.Produtos` AS p
ON v.id_produto = p.id_produto
GROUP BY p.categoria_produto
ORDER BY total_vendas DESC;

-- 4.	Nome da Consulta: receita_categorias_1_6
-- Descrição: Traz o faturamento total de vendas agrupado pela categoria do produto.
SELECT 
  p.categoria_produto,
  SUM(v.quantidade * v.preco_unitario_na_venda) AS receita_total
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` v
JOIN `t1engenhariadados.Livraria_DevSaber_1_6.Produtos` p ON v.id_produto = p.id_produto
GROUP BY p.categoria_produto
ORDER BY receita_total DESC;

-- 5.	Nome da Consulta: consulta_com_view_1_6
-- Descrição: Traz a quantidade total de vendas agrupado pelo estado e categoria.
SELECT
  estado_cliente,
  nome_produto,
  SUM(quantidade) AS quantidade_total
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas_Completas`
GROUP BY estado_cliente, nome_produto
ORDER BY estado_cliente, quantidade_total DESC;

-- 6.	Nome da Consulta: faturamento_total_mes_1_6
-- Descrição: Traz o faturamento total agrupado pelo mês.
SELECT
  EXTRACT(MONTH FROM data_venda) AS mes,
  SUM(quantidade * preco_unitario_na_venda) AS faturamento
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas`
GROUP BY mes
ORDER BY mes;

-- 7.	Nome da Consulta: media_venda_1_6
-- Descrição: Mostra o ticket médio total geral
SELECT
  AVG(quantidade * preco_unitario_na_venda) AS ticket_medio
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas`

-- 8.	Nome da Consulta: qtdade_pedidos_1_6
-- Descrição: Mostra a quantidade de pedidos por cliente
SELECT
  c.nome_cliente,
  COUNT(v.id_venda) AS numero_compras
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` v
JOIN `t1engenhariadados.Livraria_DevSaber_1_6.Clientes` c ON v.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY numero_compras DESC; 


-- 9.	Nome da Consulta: top5_vendas_1_6
-- Descrição: Exibe os 5 produtos mais vendidos
SELECT 
  p.nome_produto,
  SUM(v.quantidade) AS total_vendido
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` v
JOIN `t1engenhariadados.Livraria_DevSaber_1_6.Produtos` p ON v.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY total_vendido DESC
LIMIT 5;

-- 10.	Nome da Consulta: total_de_vendas_por_mes_1_6
-- Descrição: Mostra a quantidade de vendas realizadas por mês
SELECT
  FORMAT_TIMESTAMP('%Y-%m', CAST(v.data_venda AS TIMESTAMP)) AS mes_ano,
  SUM(v.quantidade) AS total_vendas
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas` AS v
GROUP BY mes_ano
ORDER BY mes_ano;

-- 11.	Nome da Consulta: vendas_apos_data_1_6
-- Descrição: Mostra as vendas realizadas após determinada data
SELECT 
      id_venda, nome_produto, categoria_produto, quantidade, valor_total_venda, data_venda
FROM `t1engenhariadados.Livraria_DevSaber_1_6.Vendas_Completas`
WHERE data_venda > '2024-02-02'
ORDER BY quantidade DESC
