# Criação de Tabelas e Consultas SQL 🗄️

## 📖 Sobre o Projeto
Este projeto reúne os scripts SQL desenvolvidos como atividade prática para a disciplina de **Programação e Desenvolvimento de Banco de Dados** (Unidade 1 - Estrutura de um Repositório de Dados, Aula 4 - Criação de Tabelas) do curso de Análise e Desenvolvimento de Sistemas (ADS).

O objetivo da prática foi estruturar uma base de dados relacional no MySQL, definir tipos de dados adequados para integridade das informações, realizar a carga inicial de registros e executar consultas progressivas utilizando filtros condicionais, manipulação de strings, funções de agregação, agrupamento e ordenação.

## 🚀 Tecnologias Utilizadas
- **MySQL:** Sistema Gerenciador de Banco de Dados Relacional utilizado para criação da estrutura e execução das consultas.
- **SQL (DDL, DML e DQL):** Linguagem utilizada para definição da base de dados e tabela (`CREATE`), inserção de registros (`INSERT INTO`) e extração de dados (`SELECT`).
- **MySQL Workbench:** Ambiente utilizado para escrita, execução e validação visual dos scripts e resultados.

## ⚙️ Funcionalidades e Consultas Implementadas
- **Definição da estrutura (`DDL`):** Criação do banco de dados `empresa` e da tabela `funcionarios` com chave primária autoincrementável (`id`), campos de texto (`nome`, `departamento`), valor monetário exato (`salario` em `DECIMAL(10, 2)`) e data (`data_admissao` em `DATE`).
- **Carga inicial (`DML`):** Inserção de 5 registros distribuídos entre os departamentos Financeiro, TI e Marketing, seguida de validação com `SELECT *`.
- **Filtro condicional (`WHERE`):** Listagem restrita aos colaboradores do departamento de TI.
- **Formatação de saída (`UPPER` e `AS`):** Exibição dos nomes em letras maiúsculas e renomeação dos cabeçalhos das colunas sem alterar os dados armazenados.
- **Agregação e ordenação (`SUM`, `GROUP BY` e `ORDER BY`):** Cálculo do total salarial por departamento ordenado do maior para o menor valor.
- **Busca por padrão (`LIKE`):** Filtragem de colaboradores cujo nome inicia com a letra `A` (`'A%'`).

## 📁 Estrutura de Arquivos
- `scripts/01_criacao_banco_tabela.sql`: Script DDL para criação do banco `empresa` e da tabela `funcionarios`.
- `scripts/02_insercao_dados.sql`: Script DML com a inserção dos 5 registros iniciais e consulta de conferência.
- `scripts/03_consultas.sql`: Script DQL contendo as consultas com `WHERE`, `UPPER`, `AS`, `SUM`, `GROUP BY`, `ORDER BY` e `LIKE`.
- `Banco de dados1.pdf`: Documentação acadêmica completa da atividade com evidências de execução.

## 🖥️ Como Executar
1. Certifique-se de ter um servidor **MySQL** em execução localmente e abra um cliente SQL (como **MySQL Workbench**, DBeaver ou terminal `mysql`).
2. Execute os scripts na ordem numérica indicada:
   - `scripts/01_criacao_banco_tabela.sql` para criar o banco de dados e a tabela.
   - `scripts/02_insercao_dados.sql` para popular a tabela `funcionarios`.
   - `scripts/03_consultas.sql` para executar cada consulta e visualizar os resultados.