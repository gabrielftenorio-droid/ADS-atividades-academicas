import { NgModule, provideBrowserGlobalErrorListeners } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { RouterModule } from '@angular/router';
import { CommonModule } from '@angular/common';

import { AppRoutingModule } from './app-routing-module';
import { App } from './app';

import { Cabecalho } from './components/cabecalho/cabecalho';
import { Disciplina } from './components/disciplina/disciplina';
import { Atividade } from './components/atividade/atividade';

import { Inicio } from './pages/inicio/inicio';
import { Sobre } from './pages/sobre/sobre';

@NgModule({
  declarations: [
    App,
    Cabecalho,
    Disciplina,
    Atividade,
    Inicio,
    Sobre,
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    RouterModule,
    CommonModule,
  ],
  providers: [provideBrowserGlobalErrorListeners()],
  bootstrap: [App],
})
export class AppModule {}
