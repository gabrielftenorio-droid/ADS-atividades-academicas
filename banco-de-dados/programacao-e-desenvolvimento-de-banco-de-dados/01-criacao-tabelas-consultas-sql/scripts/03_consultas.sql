USE empresa;

SELECT * FROM funcionarios
WHERE departamento = 'TI';

SELECT
    UPPER(nome) AS `Nome do Funcionário`,
    departamento AS `Área de Atuação`
FROM funcionarios;

SELECT
    departamento,
    SUM(salario) AS total_salarios
FROM funcionarios
GROUP BY departamento
ORDER BY total_salarios DESC;

SELECT * FROM funcionarios
WHERE nome LIKE 'A%';