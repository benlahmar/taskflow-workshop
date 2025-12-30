import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { API_BASE_URL } from '../core/api.config';
import { CreateTaskRequest, TaskResponse } from './task.model';

@Injectable({ providedIn: 'root' })
export class TaskService {
  private readonly base = `${API_BASE_URL}/tasks`;

  constructor(private http: HttpClient) {}

  list(): Observable<TaskResponse[]> {
    return this.http.get<TaskResponse[]>(this.base);
  }

  create(req: CreateTaskRequest): Observable<TaskResponse> {
    return this.http.post<TaskResponse>(this.base, req);
  }

  get(id: number): Observable<TaskResponse> {
    return this.http.get<TaskResponse>(`${this.base}/${id}`);
  }
}
