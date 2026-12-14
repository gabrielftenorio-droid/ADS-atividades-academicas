# Painel Acadêmico 🎓

## 📖 Sobre o Projeto
Este projeto é uma aplicação web desenvolvida com **Angular** como atividade prática para a disciplina de **Desenvolvimento em JavaScript** (Unidade 4 — Frameworks e Bibliotecas para Desenvolvimento em JavaScript) do curso de Análise e Desenvolvimento de Sistemas (ADS).

O objetivo da aplicação foi aplicar na prática a arquitetura baseada em módulos (`NgModule`), a criação de componentes reutilizáveis, a comunicação entre lógica e interface por meio de *data binding* e a navegação entre páginas utilizando o sistema de rotas do Angular. Os dados das disciplinas são definidos diretamente no código em TypeScript, sem integração com banco de dados ou APIs externas.

## 🚀 Tecnologias Utilizadas
- **Angular (v22):** Estruturação da aplicação em módulos (`NgModule`), componentização com `@Input()`, diretivas estruturais e roteamento SPA (`RouterModule` e `router-outlet`).
- **TypeScript:** Definição das listas de disciplinas, cálculo dinâmico dos indicadores e controle de estado da interface.
- **HTML5:** Estruturação semântica dos templates das páginas e componentes.
- **CSS3:** Estilização dos cartões, barras de progresso e adaptação responsiva para telas menores.
- **Node.js e npm:** Ambiente de execução e gerenciamento de dependências do projeto.

## ⚙️ Funcionalidades
- **Resumo acadêmico dinâmico:** Calcula e exibe automaticamente o total de disciplinas cadastradas (19), a quantidade de matérias aprovadas (15), as disciplinas em andamento (4) e o percentual médio de conclusão das matérias em curso.
- **Componente reutilizável (`app-disciplina`):** Recebe nome, progresso, situação de aprovação e pontuação via `@Input()`, adaptando a exibição visual de acordo com o status de cada disciplina.
- **Expansão e recolhimento de lista:** Apresenta inicialmente as 6 primeiras disciplinas aprovadas e permite alternar entre a visualização resumida e a lista completa sem recarregar a página.
- **Navegação entre páginas:** Permite alternar entre a página inicial (`/`) e a página sobre o projeto (`/sobre`), com redirecionamento automático de rotas inválidas para a página inicial.
- **Interface responsiva:** Reorganiza cartões e indicadores para manter a leitura em diferentes larguras de tela.

## 📁 Estrutura de Arquivos
- `src/app/components/cabecalho/`: Componente de cabeçalho com título e links de navegação.
- `src/app/components/disciplina/`: Componente reutilizável responsável pela exibição individual de cada disciplina.
- `src/app/pages/inicio/`: Página principal com os indicadores acadêmicos, listas de disciplinas e lógica de interação.
- `src/app/pages/sobre/`: Página institucional com o objetivo do projeto e as tecnologias utilizadas.
- `src/app/app-module.ts`: Configuração do módulo principal (`AppModule`) e declaração dos componentes.
- `src/app/app-routing-module.ts`: Definição das rotas da aplicação.

## 🖥️ Como Executar
1. Clone este repositório em sua máquina local e acesse a pasta da aplicação Angular:
   ```bash
   git clone [https://github.com/gabrielftenorio-droid/ADS-atividades-academicas.git](https://github.com/gabrielftenorio-droid/ADS-atividades-academicas.git)
   cd ADS-atividades-academicas/programacao/Javascript/04-angular/painel-academico