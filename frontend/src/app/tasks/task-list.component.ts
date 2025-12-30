import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { TaskService } from './task.service';
import { TaskResponse } from './task.model';

@Component({
  selector: 'app-task-list',
  standalone: true,
  imports: [CommonModule],
  template: `
    <section>
      <h2>Tasks</h2>
      <ul>
        <li *ngFor="let t of tasks">
          <strong>{{ t.title }}</strong>
          <small> — {{ t.status }}</small>
        </li>
      </ul>
    </section>
  `
})
export class TaskListComponent implements OnInit {
  tasks: TaskResponse[] = [];

  constructor(private tasksApi: TaskService) {}

  ngOnInit(): void {
    this.tasksApi.list().subscribe({
      next: (data) => (this.tasks = data),
      error: (err) => console.error('Failed to load tasks', err),
    });
  }
}
