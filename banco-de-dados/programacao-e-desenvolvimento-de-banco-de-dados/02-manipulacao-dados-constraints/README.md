# Manipulação de Dados, Alteração de Estruturas e Constraints 🗄️

## 📖 Sobre o Projeto
Este projeto reúne os scripts SQL desenvolvidos como atividade prática para a disciplina de **Programação e Desenvolvimento de Banco de Dados** (Unidade 2 - Manipulação de Dados e Estruturas, Aula 3 - Uso de Constraints) do curso de Análise e Desenvolvimento de Sistemas (ADS).

O objetivo da prática foi executar operações de manutenção de registros (`INSERT`, `UPDATE` e `DELETE`) na tabela `funcionarios` do banco de dados `empresa`, aplicar modificações estruturais com `ALTER TABLE` e configurar uma restrição de integridade (`UNIQUE`) para impedir o cadastro de e-mails duplicados.

## 🚀 Tecnologias Utilizadas
- **MySQL:** Sistema Gerenciador de Banco de Dados Relacional utilizado para execução das instruções DML e DDL.
- **SQL (DML e DDL):** Linguagem utilizada para manipulação dos registros e alteração do esquema da tabela e suas restrições.
- **MySQL Workbench:** Ambiente utilizado para escrita, execução e validação visual de cada etapa por meio de `SELECT` e `DESCRIBE`.

## ⚙️ Funcionalidades e Operações Implementadas
- **Conferência inicial:** Verificação da estrutura e dos registros existentes na tabela `funcionarios` com `DESCRIBE` e `SELECT *`.
- **Inserção de novos registros (`INSERT INTO`):** Inclusão de dois novos colaboradores (Bruno Costa e Fernanda Rocha) com preenchimento automático de chave primária (`AUTO_INCREMENT`) e valor `NULL` para `data_admissao`.
- **Atualização condicional (`UPDATE`):** Reajuste salarial de 10% aplicado exclusivamente ao registro com `id = 1` (Ana Silva).
- **Exclusão condicional (`DELETE FROM`):** Remoção apenas dos colaboradores vinculados ao departamento de TI (`WHERE departamento = 'TI'`).
- **Evolução estrutural (`ALTER TABLE`):** Adição da coluna `email` (`VARCHAR(100)`), alteração do tipo da coluna `salario` de `DECIMAL(10, 2)` para `FLOAT` e remoção da coluna `data_admissao`.
- **Restrição de integridade (`UNIQUE`):** Criação da constraint nomeada `uq_funcionarios_email` sobre o campo `email` para garantir unicidade dos endereços cadastrados.

## 📁 Estrutura de Arquivos
- `scripts/01_manipulacao_dados.sql`: Script DML contendo as operações de conferência, inserção, atualização salarial e exclusão por departamento.
- `scripts/02_alteracao_estrutura_constraints.sql`: Script DDL contendo as modificações estruturais com `ALTER TABLE` e a adição da constraint `UNIQUE`.
- `Banco de dados2.pdf`: Documentação acadêmica completa da atividade com evidências de execução.

## 🖥️ Como Executar
1. Certifique-se de ter um servidor **MySQL** em execução localmente com o banco `empresa` e a tabela `funcionarios` criados na atividade anterior (`01-criacao-tabelas-consultas-sql`).
2. Abra um cliente SQL (como **MySQL Workbench**, DBeaver ou terminal `mysql`) e execute os scripts na ordem numérica indicada:
   - `scripts/01_manipulacao_dados.sql` para realizar as alterações nos registros da tabela.
   - `scripts/02_alteracao_estrutura_constraints.sql` para aplicar as mudanças na estrutura da tabela e a restrição `UNIQUE`.