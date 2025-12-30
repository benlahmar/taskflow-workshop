package ma.taskflow.tasks.api;

import jakarta.validation.Valid;
import ma.taskflow.tasks.api.dto.CreateTaskRequest;
import ma.taskflow.tasks.api.dto.TaskResponse;
import ma.taskflow.tasks.app.TaskService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/tasks")
public class TaskController {

  private final TaskService service;

  public TaskController(TaskService service) {
    this.service = service;
  }

  @PostMapping
  @ResponseStatus(HttpStatus.CREATED)
  public TaskResponse create(@Valid @RequestBody CreateTaskRequest req) {
    return service.create(req);
  }

  @GetMapping
  public List<TaskResponse> list() {
    return service.list();
  }

  @GetMapping("/{id}")
  public TaskResponse get(@PathVariable Long id) {
    return service.get(id);
  }
}
