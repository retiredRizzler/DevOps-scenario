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

# Scénario DevOps : partie 3
## Déploiement sur Azure avec Terraform
### Prérequis
- Terraform installé localement
- Azure CLI installé
- Un service principal Azure configuré pour l'authentification
### Structure du dossier Terraform
```
terraform/
├── main.tf            # Configuration principale des ressources Azure
├── variables.tf       # Définition des variables Terraform
├── outputs.tf         # Sorties après déploiement
└── providers.tf       # Configuration du provider Azure
```
### Déploiement de l'infrastructure
```bash
# Naviguer vers le dossier Terraform
cd terraform
# Initialiser Terraform
terraform init
# Voir les changements planifiés
terraform plan
# Appliquer les changements
terraform apply
```
### Déploiement des images Docker sur Azure Container Registry
Une fois l'infrastructure créée, déployez vos images Docker :
```bash
# Se connecter au registre de conteneurs Azure
az acr login --name [NOM_ACR]
# Tagger les images
docker tag scenario/service-java [NOM_ACR].azurecr.io/scenario/service-java:latest
docker tag scenario/service-python [NOM_ACR].azurecr.io/scenario/service-python:latest
# Pousser les images
docker push [NOM_ACR].azurecr.io/scenario/service-java:latest
docker push [NOM_ACR].azurecr.io/scenario/service-python:latest
```
### Vérification du déploiement
Après le déploiement, vous pouvez accéder à votre application via l'URL fournie dans les sorties Terraform :
```bash
# Afficher les sorties Terraform
terraform output java_proxy_url
```
Vérifiez que la route `/proxy` du service Java affiche correctement "Hello from Flask!" si le service Python est accessible.
### Nettoyage des ressources
Pour éviter des frais inutiles sur Azure, n'oubliez pas de détruire l'infrastructure quand vous avez terminé :
```bash
terraform destroy
```

# Scénario DevOps : partie 4
## Automatisation du déploiement via le pipeline CI/CD
Le pipeline a été modifié pour inclure automatiquement la construction des images Docker et leur déploiement sur l'infrastructure Azure.

### Structure complète du pipeline
```
stages:
  - compile
  - test
  - build
  - deploy
```

### Jobs de déploiement
Le pipeline inclut désormais les étapes supplémentaires suivantes:
1. Construction des images Docker
2. Push des images vers Azure Container Registry
3. Déploiement des services sur l'infrastructure Azure

### Configuration requise
Pour que le pipeline puisse se connecter et déployer sur Azure, les variables d'environnement suivantes doivent être configurées dans GitLab CI/CD:
- `AZURE_CLIENT_ID`
- `AZURE_CLIENT_SECRET`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

### Accès au déploiement
Une fois le pipeline terminé avec succès, l'application est automatiquement déployée et accessible via l'URL fournie dans les sorties du job de déploiement.

