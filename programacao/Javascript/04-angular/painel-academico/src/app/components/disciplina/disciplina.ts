import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-disciplina',
  standalone: false,
  styleUrl: './disciplina.css',
  templateUrl: './disciplina.html',
})
export class Disciplina {
  @Input() nome: string = '';

  @Input() progresso: number = 0;

  @Input() aprovada: boolean = false;

  @Input() pontuacao: number | null = null;
}
