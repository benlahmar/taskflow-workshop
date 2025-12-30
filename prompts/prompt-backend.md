# Prompt — Spring Boot (CRUD Task)
CONTEXTE TECHNIQUE
- Java 17, Spring Boot 3, Maven
- Conventions : Controller -> Service -> Repository, DTOs, validation, exception handler
- Base : H2 in-memory (JPA)

OBJECTIF
- Implémenter API REST /api/tasks avec endpoints:
  - POST /api/tasks (create)
  - GET /api/tasks (list)
  - GET /api/tasks/{id} (get)
  - (option) PUT, DELETE

CONTRAINTES
- Pas de logique métier dans le Controller
- DTOs + validation Jakarta
- Gestion d’erreurs globale (format JSON stable)
- Code lisible, noms explicites, commentaires minimalistes

TESTS ATTENDUS
- MockMvc tests pour POST + validation + GET

SORTIE
- Fournir uniquement les fichiers Java (avec paths) + tests.
