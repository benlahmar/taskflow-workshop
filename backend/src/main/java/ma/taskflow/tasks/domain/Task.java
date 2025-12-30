package ma.taskflow.tasks.domain;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "tasks")
public class Task {

  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;

  @Column(nullable = false, length = 200)
  private String title;

  @Column(length = 2000)
  private String description;

  @Enumerated(EnumType.STRING)
  @Column(nullable = false, length = 20)
  private TaskStatus status = TaskStatus.TODO;

  @Column(nullable = false, updatable = false)
  private Instant createdAt = Instant.now();

  protected Task() {}

  public Task(String title, String description) {
    this.title = title;
    this.description = description;
    this.status = TaskStatus.TODO;
  }

  public Long getId() { return id; }
  public String getTitle() { return title; }
  public String getDescription() { return description; }
  public TaskStatus getStatus() { return status; }
  public Instant getCreatedAt() { return createdAt; }

  public void setTitle(String title) { this.title = title; }
  public void setDescription(String description) { this.description = description; }
  public void setStatus(TaskStatus status) { this.status = status; }
}
