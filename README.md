# TaskFlow — Fil rouge (Formation Développement Augmenté par l’IA)
Spring Boot + Angular

## Objectif
Ce dépôt sert de **projet fil rouge** pour les ateliers :
- Prompt engineering
- Génération de code (backend / frontend)
- Tests
- Qualité & revue de code
- Sécurité (shift-left)
- Documentation (docs-as-code)
- Automatisation (n8n)

## Organisation
- `backend/` : Spring Boot (Maven)
- `frontend/` : Angular (squelette pédagogique)
- `docs/` : documentation & diagrammes
- `prompts/` : templates de prompts (prêts à l’emploi)
- `automation/n8n-workflows/` : workflows n8n (exports JSON)

## Déroulé conseillé (branches pédagogiques)
Dans cette version “offline”, on fournit des dossiers `steps/` simulant des branches :  
`steps/step-01-prompt` … `steps/step-07-automation`

> Si vous souhaitez utiliser **Git branches** en formation : initialisez le dépôt (`git init`) puis créez les branches
> en copiant le contenu de `steps/*` vers la racine (ou en utilisant un script).

## Lancer le backend (Spring Boot)
Prérequis : JDK 17+ et Maven.
```bash
cd backend
mvn test
mvn spring-boot:run
```
API par défaut : http://localhost:8080

## Lancer le frontend (Angular)
Le dossier `frontend/` contient un **squelette pédagogique** (composants/services principaux).  
Pour un projet exécutable, faites :
```bash
# (Option 1) créer un projet Angular via CLI puis copier `src/app` depuis ce dépôt
npm i -g @angular/cli
ng new taskflow-ui --routing --style=css
# copier ensuite taskflow_repo/frontend/src/app/* dans taskflow-ui/src/app/
```
