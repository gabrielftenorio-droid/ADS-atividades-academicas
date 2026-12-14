import { ComponentFixture, TestBed } from '@angular/core/testing';
import { Disciplina } from './disciplina';

describe('Disciplina', () => {
  let component: Disciplina;
  let fixture: ComponentFixture<Disciplina>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [Disciplina],
    }).compileComponents();

    fixture = TestBed.createComponent(Disciplina);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
