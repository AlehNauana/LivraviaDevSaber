## Objetivo do Projeto:

Criar um Datawarehouse no BigQuery para gerenciar as operações de uma livraria, como registro de clientes, produtos e controle de vendas. A partir dessa criação, tem como objetivo também gerar consultas que respondam perguntas de negócio importantes.
   
## Etapas:

1. Criação de modelagem conceitual e física para que mostra o relacionamento entre tabelas
2. Criação das Tabelas Clientes, Produtos e Vendas no BigQuery
3. Ingestão dos dados em cada Tabela
4. Criação de uma View e Consultas que podem responder perguntas de negócio como:
-	Faturamento e Ticket médio
-	Estados que mais venderam
-	Agrupamento de vendas por categoria
  
## Estrutura das Tabelas:

**Tabela Clientes**  
	_Descrição: Armazena as informações pessoais sobre os clientes da livraria_  
	Colunas:
-	id_cliente (INT64): Identificador único do cliente.
-	nome_cliente (STRING): Nome completo do cliente.
-	email_cliente (STRING): Endereço de e-mail do cliente, utilizado para contato.
-	estado_cliente (STRING): Estado em que o cliente está localizado.
  
**Tabela Produtos**  
	_Descrição: Contém detalhes sobre os produtos oferecidos para venda pela livraria_  
	Colunas:
-	id_produto (INT64): Identificador único do produto.
-	nome_produto (STRING): Nome do produto oferecido.
-	categoria_produto (STRING): Descreve qual categoria o produto se enquadra
-	preco_produto (NUMERIC): Preço de venda do produto.
  
**Tabela Vendas**  
	_Descrição: Registra as vendas realizadas pela livraria_  
	Colunas:
-	id_venda (INT64): Identificador único da venda.
-	id_cliente (INT64): Se relaciona com a Coluna de origem da tabela Cliente. Indica o cliente que fez a compra.
-	Id_produto (INT64): Se relaciona com a Coluna de origem da tabela Produto. Indica qual produto foi comprado.
-	data_venda (DATE): Indica a data em que a compra foi realiza.
-	quantidade (INT64): Número de unidades de produto vendidas na transação.
-	preco_unitario_na_venda (NUMERIC): Indica o preço unitário da venda.
 
