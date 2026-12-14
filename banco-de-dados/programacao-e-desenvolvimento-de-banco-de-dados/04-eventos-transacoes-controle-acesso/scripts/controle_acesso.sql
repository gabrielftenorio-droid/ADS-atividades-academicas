USE empresa;

-- 1. Simulação de permissão anterior e revogação do acesso de alteração de salário do usuario_junior
GRANT SELECT, UPDATE (salario) ON empresa.funcionarios TO 'usuario_junior'@'%';
REVOKE UPDATE (salario) ON empresa.funcionarios FROM 'usuario_junior'@'%';

-- 2. Concessão de permissão de leitura e alteração exclusiva na coluna salario para o usuario_senior
GRANT SELECT, UPDATE (salario) ON empresa.funcionarios TO 'usuario_senior'@'%';

-- Atualização da tabela de privilégios do servidor
FLUSH PRIVILEGES;

-- 3. Conferência das permissões ativas de cada usuário
SHOW GRANTS FOR 'usuario_junior'@'%';
SHOW GRANTS FOR 'usuario_senior'@'%';