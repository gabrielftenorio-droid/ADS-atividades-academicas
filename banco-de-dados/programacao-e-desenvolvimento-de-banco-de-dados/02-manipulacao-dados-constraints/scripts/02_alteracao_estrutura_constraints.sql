USE empresa;

ALTER TABLE funcionarios
ADD email VARCHAR(100);

DESCRIBE funcionarios;

ALTER TABLE funcionarios
MODIFY COLUMN salario FLOAT;

DESCRIBE funcionarios;

ALTER TABLE funcionarios
DROP COLUMN data_admissao;

DESCRIBE funcionarios;

ALTER TABLE funcionarios
ADD CONSTRAINT uq_funcionarios_email UNIQUE (email);

DESCRIBE funcionarios;