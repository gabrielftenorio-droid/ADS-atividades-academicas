USE empresa;

-- Criação do evento para reajuste salarial anual de 3% com início imediato
CREATE EVENT IF NOT EXISTS reajuste_salarial_anual
ON SCHEDULE EVERY 1 YEAR
STARTS CURRENT_TIMESTAMP
DO
    UPDATE funcionarios
    SET salario = salario * 1.03
    WHERE id > 0;

-- Conferência do evento agendado no banco empresa
SHOW EVENTS FROM empresa;

-- Conferência dos salários após a execução imediata do evento
SELECT * FROM funcionarios;