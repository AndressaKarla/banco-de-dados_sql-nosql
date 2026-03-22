-- criar banco de dados
CREATE DATABASE banco;

-- verificar qual banco foi criado
SHOW DATABASES;

-- selecionar o banco de dados criado
USE banco;

-- criar tabelas
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE contas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titular VARCHAR(100) NOT NULL,
    saldo DECIMAL(10, 2) NOT NULL, -- 10 dígitos no total, mas 2 dígitos são casas decimais
    ativa BOOLEAN DEFAULT TRUE
);

-- criar tabela com relacionamentos
CREATE TABLE transferencias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    conta_origem_id INT NOT NULL,
    conta_destino_id INT NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    autenticada BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (conta_origem_id) REFERENCES contas(id),
    FOREIGN KEY (conta_destino_id) REFERENCES contas(id)
);

-- verificar como a tabela foi criada
DESCRIBE contas;

-- verificar qual tabela foi criada
SHOW TABLES;

-- inserir dados em registros nas tabelas
INSERT INTO usuarios (id, username, senha) VALUES (1, 'andressa.karla', '123456');
INSERT INTO contas (id, titular, saldo) VALUES (1, 'João da Silva', 15000.00); 
INSERT INTO contas (id, titular, saldo) VALUES (2, 'Isabela Lopes', 23000.00); 

-- inserir manualmente data e hora com +3h "YYYY-MM-DD HH:mm:ss" (UTC - Horário Universal) -> -3h (BRT - Horário de Brasília)
-- 2026-03-05 13:19:00 (UTC) -> 10:19:00 (BRT)
INSERT INTO transferencias (id, conta_origem_id, conta_destino_id, valor, data_hora, autenticada) VALUES (1, 1, 2, 5000.01, '2026-03-05 13:19:00', 1);

-- inserir automaticamente data e hora com +3h "DATETIME DEFAULT CURRENT_TIMESTAMP" (UTC - Horário Universal) -> -3h (BRT - Horário de Brasília)
-- 2026-03-05 13:19:59 (UTC) -> 10:19:59 (BRT)
INSERT INTO transferencias (id, conta_origem_id, conta_destino_id, valor) VALUES (2, 2, 1, 10.00);

-- apresentar todas as colunas de todos os registros da tabela ordenados por padrão pela coluna "id" de forma crescente "ASC" (do menor para o maior)
SELECT * FROM contas;
SELECT * FROM transferencias;

-- apresentar algumas colunas de todos os registros da tabela
SELECT titular, saldo FROM contas;

-- apresentar todas as colunas de parte dos registros da tabela
-- apresentar titular que contém a letra "i" minúscula ou maiúscula (não case-sensitive)
SELECT * FROM contas WHERE titular LIKE '%i%';
-- apresentar titular que começa com a letra "i" minúscula ou maiúscula (não case-sensitive)
SELECT * FROM contas WHERE titular LIKE 'i%';

-- alterar alguns dados em um registro na tabela
UPDATE contas SET saldo = 90000.50 WHERE id = 1;

-- apresentar uma determinada quantidade de registros da tabela
SELECT * FROM contas LIMIT 1;

-- apresentar todos os registros da tabela ordenados por uma determinada coluna de forma decrescente "DESC" (do maior para o menor)
SELECT * FROM contas ORDER BY id DESC;

-- apresentar registros relacionados em tabelas por meio de "JOIN" 
SELECT 
  transferencias.id, 
  origem.titular AS titular_origem, 
  destino.titular AS titular_destino, 
  transferencias.valor, 
  transferencias.data_hora, 
  transferencias.autenticada 
FROM 
  transferencias 
  JOIN contas AS origem ON transferencias.conta_origem_id = origem.id 
  JOIN contas AS destino ON transferencias.conta_destino_id = destino.id;

-- apresentar registros relacionados em tabelas por meio de várias tabelas no "FROM" e condições no "WHERE"
SELECT 
	transferencias.id,
	origem.titular AS titular_origem,
	destino.titular AS titular_destino,
	transferencias.valor,
	transferencias.data_hora,
	transferencias.autenticada
FROM 
	transferencias,
	contas origem,
	contas destino
WHERE 
	transferencias.conta_origem_id = origem.id
	AND transferencias.conta_destino_id = destino.id;

-- apresentar registros relacionados em tabelas por meio de subqueries no "SELECT"
SELECT 
  transferencias.id, 
  (
    SELECT 
      titular 
    FROM 
      contas 
    WHERE 
      contas.id = transferencias.conta_origem_id
  ) AS titular_origem, 
  (
    SELECT 
      titular 
    FROM 
      contas 
    WHERE 
      contas.id = transferencias.conta_destino_id
  ) AS titular_destino, 
  transferencias.valor, 
  transferencias.data_hora, 
  transferencias.autenticada 
FROM 
  transferencias;

-- apresentar registros relacionados em tabelas por meio de subqueries no "FROM"
SELECT 
  transferencias.id, 
  origem.titular AS titular_origem, 
  destino.titular AS titular_destino, 
  transferencias.valor, 
  transferencias.data_hora, 
  transferencias.autenticada 
FROM 
  transferencias, 
  (
    SELECT 
      id, 
      titular 
    FROM 
      contas
  ) AS origem, 
  (
    SELECT 
      id, 
      titular 
    FROM 
      contas
  ) AS destino 
WHERE 
  transferencias.conta_origem_id = origem.id 
  AND transferencias.conta_destino_id = destino.id;

-- excluir um registro da tabela
DELETE FROM contas WHERE id = 2;
