package ma.taskflow.tasks.app;

import ma.taskflow.tasks.api.dto.CreateTaskRequest;
import ma.taskflow.tasks.api.dto.TaskResponse;
import ma.taskflow.tasks.domain.Task;
import ma.taskflow.tasks.infra.TaskRepository;
import ma.taskflow.tasks.shared.NotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class TaskService {

  private final TaskRepository repo;

  public TaskService(TaskRepository repo) {
    this.repo = repo;
  }

  @Transactional
  public TaskResponse create(CreateTaskRequest req) {
    Task task = new Task(req.title(), req.description());
    Task saved = repo.save(task);
    return toResponse(saved);
  }

  @Transactional(readOnly = true)
  public List<TaskResponse> list() {
    return repo.findAll().stream().map(this::toResponse).toList();
  }

  @Transactional(readOnly = true)
  public TaskResponse get(Long id) {
    Task task = repo.findById(id).orElseThrow(() -> new NotFoundException("Task not found: " + id));
    return toResponse(task);
  }

  private TaskResponse toResponse(Task t) {
    return new TaskResponse(t.getId(), t.getTitle(), t.getDescription(), t.getStatus(), t.getCreatedAt());
  }
}
