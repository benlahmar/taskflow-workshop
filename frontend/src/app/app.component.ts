import { Component } from '@angular/core';
import { TaskListComponent } from './tasks/task-list.component';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [TaskListComponent],
  template: `
    <main style="padding:16px; font-family: system-ui, -apple-system, Segoe UI, Roboto;">
      <h1>TaskFlow</h1>
      <app-task-list></app-task-list>
    </main>
  `
})
export class AppComponent {}
