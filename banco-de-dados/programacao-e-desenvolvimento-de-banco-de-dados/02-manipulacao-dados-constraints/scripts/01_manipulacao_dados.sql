USE empresa;

DESCRIBE funcionarios;
SELECT * FROM funcionarios;

INSERT INTO funcionarios (nome, departamento, salario) VALUES
('Bruno Costa', 'RH', 4200.00),
('Fernanda Rocha', 'TI', 6000.00);

SELECT * FROM funcionarios;

UPDATE funcionarios
SET salario = salario * 1.10
WHERE id = 1;

SELECT * FROM funcionarios;

DELETE FROM funcionarios
WHERE departamento = 'TI';

SELECT * FROM funcionarios;