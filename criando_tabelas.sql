--FORMULA PARA CRIAR TABELAS NO BANCO DE DADOS:
CREATE TABLE nome_da_tabela (
    nome_da_coluna1 tipo_de_dado (quantidade de carateres) [restrições],
    nome_da_coluna2 tipo_de_dado (quantidade de carateres) [Nulo ou não nulo],
    ...
    PRIMARY KEY (nome_da_coluna1)
);
EXEMPLO DE CRIAÇÃO DE TABELA:

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(50),
    score INT
);


-- Forma 1 de definir chave primária: Definir diretamente na coluna
CREATE TABLE Funcionarios (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL
);

-- Forma 2 de definir chave primária: Definir como restrição de tabela (permite nomear a restrição)
CREATE TABLE Funcionarios (
    ID INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Funcionarios_ID PRIMARY KEY CLUSTERED (ID)
);

--Definir chave estrangeira (foreign key) para relacionar tabelas
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);