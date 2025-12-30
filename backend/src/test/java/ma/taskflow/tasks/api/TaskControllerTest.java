package ma.taskflow.tasks.api;

import com.fasterxml.jackson.databind.ObjectMapper;
import ma.taskflow.tasks.api.dto.CreateTaskRequest;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
class TaskControllerTest {

  @Autowired MockMvc mvc;
  @Autowired ObjectMapper om;

  @Test
  void create_shouldReturn201_andPersist() throws Exception {
    var req = new CreateTaskRequest("First task", "Created by test");
    mvc.perform(post("/api/tasks")
        .contentType(MediaType.APPLICATION_JSON)
        .content(om.writeValueAsString(req)))
      .andExpect(status().isCreated())
      .andExpect(jsonPath("$.id").exists())
      .andExpect(jsonPath("$.title").value("First task"));
  }

  @Test
  void create_shouldValidateTitle() throws Exception {
    var req = new CreateTaskRequest("", "desc");
    mvc.perform(post("/api/tasks")
        .contentType(MediaType.APPLICATION_JSON)
        .content(om.writeValueAsString(req)))
      .andExpect(status().isBadRequest())
      .andExpect(jsonPath("$.validationErrors.title").exists());
  }
}
