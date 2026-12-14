import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

import { Inicio } from './pages/inicio/inicio';
import { Sobre } from './pages/sobre/sobre';

const routes: Routes = [
  { path: '', component: Inicio },
  { path: 'sobre', component: Sobre },
  { path: '**', redirectTo: '' },
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule],
})
export class AppRoutingModule {}
