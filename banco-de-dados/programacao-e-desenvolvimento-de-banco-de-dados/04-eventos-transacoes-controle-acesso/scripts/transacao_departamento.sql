USE empresa;

-- 1. Transação concluída com sucesso (COMMIT): transferência de Bruno Costa (id = 6) do RH para TI
START TRANSACTION;

UPDATE funcionarios
SET departamento = 'TI'
WHERE id = 6;

INSERT INTO log_transacoes (funcionario_id, departamento_anterior, departamento_novo)
VALUES (6, 'RH', 'TI');

COMMIT;

-- 2. Simulação de falha e reversão (ROLLBACK): tentativa de mover Ana Silva (id = 1)
START TRANSACTION;

UPDATE funcionarios
SET departamento = 'Logística'
WHERE id = 1;

INSERT INTO log_transacoes (funcionario_id, departamento_anterior, departamento_novo)
VALUES (1, 'Financeiro', 'Logística');

-- Desfaz as alterações pendentes antes da confirmação
ROLLBACK;

-- 3. Conferência final das tabelas funcionarios e log_transacoes
SELECT * FROM funcionarios;
SELECT * FROM log_transacoes;