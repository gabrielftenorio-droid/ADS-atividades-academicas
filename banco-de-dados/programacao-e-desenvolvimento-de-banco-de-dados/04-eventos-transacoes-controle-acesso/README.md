# Eventos Agendados, Transações e Controle de Acesso em SQL 🗄️

## 📖 Sobre o Projeto
Este projeto reúne os scripts SQL desenvolvidos como atividade prática para a disciplina de **Programação e Desenvolvimento de Banco de Dados** (Unidade 4 - Recursos Avançados em Banco de Dados, Aula 3 - Controle de Acesso) do curso de Análise e Desenvolvimento de Sistemas (ADS).

O objetivo da prática foi aplicar recursos avançados de administração e segurança no banco de dados `empresa`, implementando uma rotina automática de reajuste salarial com `EVENT`, operações atômicas entre tabelas com `START TRANSACTION`, `COMMIT` e `ROLLBACK`, e políticas de privilégios por coluna utilizando `GRANT` e `REVOKE`.

## 🚀 Tecnologias Utilizadas
- **MySQL:** Sistema Gerenciador de Banco de Dados Relacional utilizado para agendamento de eventos, controle transacional e gestão de privilégios de usuários.
- **SQL (DDL, DML, TCL e DCL):** Linguagem utilizada para criação de tabelas de auditoria, manipulação de registros, controle de transações (`COMMIT`/`ROLLBACK`) e controle de acesso (`GRANT`/`REVOKE`).
- **MySQL Workbench:** Ambiente utilizado para gerenciamento de contas de usuário, execução dos scripts e validação das restrições de acesso.

## ⚙️ Funcionalidades e Operações Implementadas
- **Preparação do ambiente e auditoria (`preparacao.sql`):** Ativação do agendador interno do servidor (`SET GLOBAL event_scheduler = ON`), conferência da tabela `funcionarios` e criação da tabela `log_transacoes` para histórico de movimentações departamentais.
- **Automação com evento agendado (`evento_reajuste.sql`):** Criação do evento `reajuste_salarial_anual` (`ON SCHEDULE EVERY 1 YEAR` com `STARTS CURRENT_TIMESTAMP`) para aplicar automaticamente acréscimo salarial de 3% (`salario = salario * 1.03`) na tabela `funcionarios`.
- **Controle transacional (`transacao_departamento.sql`):** Transferência departamental de Bruno Costa (`id = 6`) do RH para TI com registro simultâneo em `log_transacoes` confirmada via `COMMIT`, seguida de simulação de transferência de Ana Silva (`id = 1`) revertida integralmente via `ROLLBACK`.
- **Controle de acesso por coluna (`controle_acesso.sql`):** Configuração das contas `usuario_junior` e `usuario_senior` com `GRANT`, `REVOKE` e `FLUSH PRIVILEGES`, restringindo a alteração da coluna `salario` (`UPDATE (salario)`) em `empresa.funcionarios` apenas ao perfil sênior enquanto o perfil júnior mantém apenas leitura (`SELECT`).

## 📁 Estrutura de Arquivos
- `scripts/preparacao.sql`: Script de ativação do `event_scheduler`, conferência de `funcionarios` e criação da tabela `log_transacoes`.
- `scripts/evento_reajuste.sql`: Script de criação e validação do evento `reajuste_salarial_anual`.
- `scripts/transacao_departamento.sql`: Script com blocos transacionais demonstrando `START TRANSACTION`, `COMMIT` e `ROLLBACK`.
- `scripts/controle_acesso.sql`: Script de gestão de privilégios (`GRANT`, `REVOKE`, `FLUSH PRIVILEGES` e `SHOW GRANTS`) para `usuario_junior` e `usuario_senior`.
- `Banco de dados4.pdf`: Documentação acadêmica completa da atividade com evidências de execução.

## 🖥️ Como Executar
1. Certifique-se de ter um servidor **MySQL** em execução localmente com o banco `empresa` e a tabela `funcionarios` configurados nas atividades anteriores (`01-criacao-tabelas-consultas-sql` e `02-manipulacao-dados-constraints`), além das contas `'usuario_junior'@'%'` e `'usuario_senior'@'%'` criadas no servidor.
2. Abra um cliente SQL (como **MySQL Workbench**, DBeaver ou terminal `mysql`) conectado como administrador (`root`) e execute os scripts na ordem indicada:
   - `scripts/preparacao.sql` para ativar o agendador de eventos e criar a tabela `log_transacoes`.
   - `scripts/evento_reajuste.sql` para criar e validar o evento de reajuste salarial anual.
   - `scripts/transacao_departamento.sql` para executar os testes de `COMMIT` e `ROLLBACK`.
   - `scripts/controle_acesso.sql` para aplicar e conferir as regras de privilégio dos usuários.