USE empresa;

-- 1. Ativação e conferência do agendador de eventos do MySQL
SET GLOBAL event_scheduler = ON;
SHOW VARIABLES LIKE 'event_scheduler';

-- 2. Conferência da estrutura e dos registros atuais da tabela funcionarios
DESCRIBE funcionarios;
SELECT * FROM funcionarios;

-- 3. Criação da tabela de log para registrar as movimentações da transação
CREATE TABLE IF NOT EXISTS log_transacoes (
    id INT NOT NULL AUTO_INCREMENT,
    funcionario_id INT NOT NULL,
    departamento_anterior VARCHAR(50) NOT NULL,
    departamento_novo VARCHAR(50) NOT NULL,
    data_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);