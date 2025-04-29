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
└── docker-compose.yml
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