import { Component } from '@angular/core';

@Component({
  selector: 'app-inicio',
  standalone: false,
  styleUrl: './inicio.css',
  templateUrl: './inicio.html',
})
export class Inicio {
  nomeAluno: string = 'Estudante de ADS';

  periodo: string = '2026';

  mostrarTodasAprovadas: boolean = false;

  disciplinasAprovadas = [
    'Engenharia de Software',
    'Projeto Integrado Inovação - Análise e Desenvolvimento de Sistemas',
    'Análise e Modelagem de Sistemas',
    'Linguagem de Programação',
    'Lógica e Matemática Computacional',
    'Algoritmos e Programação Estruturada',
    'Análise Orientada a Objetos',
    'Projeto de Extensão I - Análise e Desenvolvimento de Sistemas',
    'Green IT',
    'Linguagem Orientada a Objetos',
    'Modelagem de Dados',
    'Sistemas Operacionais',
    'Computação em Nuvem',
    'Frameworks para Desenvolvimento de Software',
    'Programação Web',
  ];

  disciplinasEmAndamento = [
    {
      nome: 'Desenvolvimento em JavaScript',
      progresso: 86,
      situacao: 'Cursando',
    },
    {
      nome: 'Projeto Integrado Interdisciplinar - Análise e Desenvolvimento de Sistemas',
      progresso: 0,
      situacao: 'Cursando',
    },
    {
      nome: 'Qualidade e Automação de Testes',
      progresso: 92,
      situacao: 'Cursando',
    },
    {
      nome: 'Programação e Desenvolvimento de Banco de Dados',
      progresso: 0,
      situacao: 'Cursando',
    },
  ];

  get totalDisciplinas(): number {
    return this.disciplinasAprovadas.length +
      this.disciplinasEmAndamento.length;
  }

  get totalAprovadas(): number {
    return this.disciplinasAprovadas.length;
  }

  get totalEmAndamento(): number {
    return this.disciplinasEmAndamento.length;
  }

  get progressoMedio(): number {
    if (this.disciplinasEmAndamento.length === 0) {
      return 0;
    }

    const soma = this.disciplinasEmAndamento.reduce(
      (total, disciplina) => total + disciplina.progresso,
      0
    );

    return Math.round(soma / this.disciplinasEmAndamento.length);
  }

  get disciplinasAprovadasExibidas(): string[] {
    if (this.mostrarTodasAprovadas) {
      return this.disciplinasAprovadas;
    }

    return this.disciplinasAprovadas.slice(0, 6);
  }

  alternarDisciplinasAprovadas(): void {
    this.mostrarTodasAprovadas = !this.mostrarTodasAprovadas;
  }
}
