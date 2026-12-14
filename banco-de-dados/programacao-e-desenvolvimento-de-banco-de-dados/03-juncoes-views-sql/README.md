# Junções (JOIN) e Visões (VIEW) em SQL 🗄️

## 📖 Sobre o Projeto
Este projeto reúne os scripts SQL desenvolvidos como atividade prática para a disciplina de **Programação e Desenvolvimento de Banco de Dados** (Unidade 3 - Consultas Avançadas com SQL, Aula 1 - Junções com Banco de Dados) do curso de Análise e Desenvolvimento de Sistemas (ADS).

O objetivo da prática foi implementar fisicamente o banco de dados `Loja` a partir de um Diagrama Entidade-Relacionamento (DER), configurar chaves primárias, chaves estrangeiras e restrições de nulidade, realizar a carga inicial respeitando a integridade referencial e criar uma visão (`VIEW`) com junção entre tabelas para listar contas a receber em aberto.

## 🚀 Tecnologias Utilizadas
- **MySQL:** Sistema Gerenciador de Banco de Dados Relacional utilizado para criação do esquema, chaves estrangeiras e visões.
- **SQL (DDL, DML e DQL):** Linguagem utilizada para definição das tabelas (`CREATE TABLE`), inserção de registros (`INSERT INTO`), junções (`INNER JOIN`) e criação de visões (`CREATE VIEW`).
- **MySQL Workbench:** Ambiente utilizado para desenvolvimento, execução e validação visual dos scripts e da visão criada.

## ⚙️ Funcionalidades e Operações Implementadas
- **Implementação física do DER (`DDL`):** Criação do banco de dados `Loja` e das tabelas `Estado`, `Municipio`, `Cliente` e `ContaReceber` com chaves primárias autoincrementáveis, índices, chaves estrangeiras (`FOREIGN KEY`), campos opcionais (`NULL`) e domínio controlado (`ENUM('1', '2', '3')`).
- **Carga inicial com integridade referencial (`inserir.sql`):** Inserção ordenada de registros nas quatro tabelas (`Estado` -> `Municipio` -> `Cliente` -> `ContaReceber`), contemplando campos opcionais nulos e diferentes status de conta.
- **Junção e criação de visão (`consulta.sql`):** Construção da visão `vw_ContasNaoPagas` utilizando `INNER JOIN` entre `ContaReceber` e `Cliente` com filtro `WHERE cr.Situação = '1'`, exibindo ID da conta, nome e CPF do cliente, data de vencimento e valor.

## 📁 Estrutura de Arquivos
- `scripts/01_criacao_banco_loja.sql`: Script DDL para criação do banco `Loja` e das quatro tabelas relacionadas.
- `scripts/inserir.sql`: Script DML para inserção dos registros iniciais nas tabelas e consultas de validação.
- `scripts/consulta.sql`: Script DQL com a criação e consulta da visão `vw_ContasNaoPagas`.
- `Banco de dados3.pdf`: Documentação acadêmica completa da atividade com evidências de execução.

## 🖥️ Como Executar
1. Certifique-se de ter um servidor **MySQL** em execução localmente e abra um cliente SQL (como **MySQL Workbench**, DBeaver ou terminal `mysql`).
2. Execute os scripts na ordem indicada:
   - `scripts/01_criacao_banco_loja.sql` para criar o banco de dados `Loja` e suas tabelas.
   - `scripts/inserir.sql` para inserir os dados respeitando a ordem das chaves estrangeiras.
   - `scripts/consulta.sql` para criar e consultar a visão `vw_ContasNaoPagas`.