USE Loja;

-- 1. Inserção de dados na tabela Estado
INSERT INTO Estado (Nome, UF) VALUES
('Distrito Federal', 'DF'),
('Goiás', 'GO'),
('São Paulo', 'SP');

-- 2. Inserção de dados na tabela Municipio (referenciando Estado_ID)
INSERT INTO Municipio (Estado_ID, Nome, CodIBGE) VALUES
(1, 'Brasília', 5300108),
(2, 'Goiânia', 5208707),
(3, 'São Paulo', 3550308);

-- 3. Inserção de dados na tabela Cliente (referenciando Municipio_ID)
INSERT INTO Cliente (Nome, CPF, Celular, EndLogradouro, EndNumero, EndMunicipio, EndCEP, Municipio_ID) VALUES
('Ana Paula Mendes', '12345678901', '61991234567', 'SQN 205 Bloco A', '104', 5300108, '70843010', 1),
('Carlos Eduardo Silva', '23456789012', '62992345678', 'Avenida Goiás', '450', 5208707, '74005010', 2),
('Mariana Costa Oliveira', '34567890123', NULL, 'Avenida Paulista', '1200', 3550308, '01310100', 3);

-- 4. Inserção de dados na tabela ContaReceber (referenciando Cliente_ID)
-- Situação: '1' = Conta registrada (não paga) | '2' = Conta cancelada | '3' = Conta paga
INSERT INTO ContaReceber (Cliente_ID, FaturaVendaID, DataConta, DataVencimento, Valor, Situação) VALUES
(1, 1001, '2026-11-10', '2026-12-10', 450.00, '1'),
(2, 1002, '2026-11-12', '2026-12-15', 1280.50, '1'),
(3, 1003, '2026-11-05', '2026-11-20', 320.00, '3'),
(1, NULL, '2026-11-18', '2026-12-01', 199.90, '2');

-- Validação dos dados inseridos em todas as tabelas
SELECT * FROM Estado;
SELECT * FROM Municipio;
SELECT * FROM Cliente;
SELECT * FROM ContaReceber;