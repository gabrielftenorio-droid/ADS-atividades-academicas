USE Loja;

-- Criação da visão (VIEW) para retornar as contas a receber ainda não pagas (Situação = '1')
CREATE VIEW vw_ContasNaoPagas AS
SELECT
    cr.ID AS ID_Conta,
    c.Nome AS Nome_Cliente,
    c.CPF AS CPF_Cliente,
    cr.DataVencimento AS Data_Vencimento,
    cr.Valor AS Valor_Conta
FROM ContaReceber AS cr
INNER JOIN Cliente AS c
    ON cr.Cliente_ID = c.ID
WHERE cr.Situação = '1';

-- Teste da visão criada para validar os dados retornados
SELECT * FROM vw_ContasNaoPagas;