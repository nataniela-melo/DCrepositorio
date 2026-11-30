-- 1. DDL (Data Definition Language)- Define a estrutura do BD, aqui estão exemplos de uso dos comandos DDL:
--1.1-CRIAR TABELA (CREATE TABLE) - Cria uma nova tabela no banco de dados.)
create table exemplo (
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (50) NOT NULL,
idade int,
local VARCHAR (100) NULL

);

--1.2-ALTERAR A BD (ALTER TABLE) 
ALTER TABLE exemplo ADD COLUMN email VARCHAR(100) NULL; --Adiciona uma nova coluna à tabela existente.
ALTER TABLE exemplo MODIFY COLUMN nome VARCHAR(100) NOT NULL; --Altera o tipo de dado ou restrições de uma coluna existente.
ALTER TABLE exemplo DROP COLUMN email; --Remove uma coluna da tabela existente.

--1.3-DROPAR TABELA (DROP TABLE) - Remove uma tabela existente do banco de dados.
DROP TABLE exemplo;-- Apaga a tabela "exemplo" do banco de dados, incluindo todos os dados contidos nela.

--1.4-TRUNCATE TABLE - Remove todos os registros de uma tabela, mas mantém a estrutura da tabela.
TRUNCATE TABLE exemplo; -- Remove todos os registros da tabela "exemplo", mas mantém a tabela e a estrutura dela.

-- 2. DML (Data Manipulation Language) - Manipula os dados dentro das tabelas, aqui estão exemplos de uso dos comandos DML:

--2.1-INSERIR DADOS (INSERT INTO) - Insere novos registros em uma tabela.

INSERT INTO exemplo (nome, idade, local) ---aqui voce idica os campos que deseja inserir os dados, e em seguida, voce indica os valores que deseja inserir.
VALUES ('João', 30, 'São Paulo'); -- Insere um novo registro na tabela "exemplo".


--2.3- SELECT - Recupera dados de uma ou mais tabelas.
SELECT * FROM exemplo; -- Recupera todos os registros da tabela "exemplo".  


--2.4- UPDATE - Atualiza registros existentes em uma tabela.
UPDATE exemplo 
SET idade = 31 
WHERE nome = 'João'; -- Atualiza a idade do registro com o nome "João" para 31 na tabela "exemplo".


--2.5- DELETE - Remove registros existentes de uma tabela.
DELETE FROM exemplo 
WHERE nome = 'João'; -- Remove o registro com o nome "João" da tabela "exemplo".

--2.6- MERGE - Combina operações de inserção, atualização e exclusão em uma única instrução.
MERGE INTO exemplo AS target    

--3. DCL (Data Control Language) - Controla o acesso aos dados no banco de dados, aqui estão exemplos de uso dos comandos DCL:

--3.1- GRANT - Concede permissões a usuários ou roles.
GRANT SELECT ON exemplo TO usuario; -- Concede permissão de SELECT na tabela "exemplo" ao usuário "usuario".

--3.2- REVOKE - Revoga permissões concedidas a usuários ou roles.
REVOKE SELECT ON exemplo FROM usuario; -- Revoga a permissão de SELECT na tabela "exemplo" do usuário "usuario".

--4.TCL (Transaction Control Language) - Controla as transações no banco de dados, aqui estão exemplos de uso dos comandos TCL:
--4.1-Inicia uma transação, insere e confirma
START TRANSACTION;
INSERT INTO exemplo (id, nome, idade, local)
VALUES (6, Ana, 23, LUANDA);
COMMIT;


--4.2- ROLLBACK Desfaz as alterações desde o último COMMIT (ou desde o início da transação).
-- Inicia transação, tenta inserir, mas algo falha e desfaz tudo
START TRANSACTION;
UPDATE exemplo SET nome = 'Nome Errado' WHERE id = 1;
ROLLBACK;  -- O nome volta a ser o original

--4.3- SAVEPOINT Cria um ponto de restauro dentro de uma transação.
START TRANSACTION;
INSERT INTO pedidos (id, cliente_id, valor) VALUES (11, 1, 100.00);
SAVEPOINT ponto_seguro;

-- Se algo correr mal a partir daqui, pode voltar apenas ao ponto seguro
INSERT INTO pedidos (id, cliente_id, valor) VALUES (12, 1, 999.99);
ROLLBACK TO ponto_seguro;  -- Desfaz apenas o segundo INSERT
COMMIT;  -- Grava o primeiro INSERT

















