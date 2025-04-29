# Scénario DevOps : partie 1

## Prérequis
- Docker
- Docker Compose

## Structure du projet
```
├── service-java/
│   ├── src/
│   ├── pom.xml
│   └── Dockerfile
├── service-python/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
├── docker-compose.yml
└── .gitlab-ci.yml
```

## Installation et lancement
1. Clonez ce dépôt:
   ```bash
   git clone [URL-du-dépôt]
   cd [nom-du-dépôt]
   ```
2. Construisez les images Docker:
   ```bash
   docker build -t scenario/service-java ./service-java
   docker build -t scenario/service-python ./service-python
   ```
3. Lancez les services avec Docker Compose:
   ```bash
   docker-compose up -d
   ```
4. Accédez au service principal:
   - http://localhost:8080/proxy

# Scénario DevOps : partie 2

## Pipeline CI

Le projet inclut un pipeline CI qui s'exécute automatiquement à chaque push dans le dépôt GitLab. Ce pipeline:

1. Compile l'application Java
2. Exécute les tests pour les deux services

## Structure du pipeline
```
stages:
  - compile
  - test
```

Le pipeline est configuré dans le fichier `.gitlab-ci.yml` à la racine du projet.

## Accès aux résultats des tests

Les résultats des tests sont disponibles dans l'interface GitLab CI/CD après chaque exécution du pipeline.