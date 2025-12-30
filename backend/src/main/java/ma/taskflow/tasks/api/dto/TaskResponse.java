package ma.taskflow.tasks.api.dto;

import ma.taskflow.tasks.domain.TaskStatus;
import java.time.Instant;

public record TaskResponse(
    Long id,
    String title,
    String description,
    TaskStatus status,
    Instant createdAt
) {}
