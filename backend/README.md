# Backend — TaskFlow (Spring Boot)
## Endpoints
- `POST /api/tasks` : créer une tâche
- `GET /api/tasks` : lister
- `GET /api/tasks/{id}` : récupérer

## H2 Console
- `/h2-console` (JDBC URL: `jdbc:h2:mem:taskflow`)

## Ateliers : extensions possibles
- Ajouter `PUT /api/tasks/{id}` et `DELETE /api/tasks/{id}`
- Ajouter OpenAPI via springdoc (décommenter la dépendance)
- Ajouter sécurité (Spring Security + JWT) en atelier 7
