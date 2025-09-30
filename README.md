# DevOps Scenario: Part 1

## Prerequisites
- Docker
- Docker Compose

## Project Structure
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

## Installation and Startup

1. Clone this repository:
   ```bash
   git clone [repository-URL]
   cd [repository-name]
   ```

2. Build the Docker images:
   ```bash
   docker build -t scenario/service-java ./service-java
   docker build -t scenario/service-python ./service-python
   ```

3. Launch the services with Docker Compose:
   ```bash
   docker-compose up -d
   ```

4. Access the main service:
   - http://localhost:8080/proxy

# DevOps Scenario: Part 2

## CI Pipeline

The project includes a CI pipeline that runs automatically with every push to the GitLab repository. This pipeline:

1. Compiles the Java application
2. Executes tests for both services

## Pipeline Structure

```
stages:
  - compile
  - test
```

The pipeline is configured in the `.gitlab-ci.yml` file at the project root.

## Accessing Test Results

Test results are available in the GitLab CI/CD interface after each pipeline execution.

# DevOps Scenario: Part 3

## Deployment on Azure with Terraform

### Prerequisites
- Terraform installed locally
- Azure CLI installed
- An Azure service principal configured for authentication

### Terraform Folder Structure

```
terraform/
├── main.tf            # Main Azure resource configuration
├── variables.tf       # Terraform variable definitions
├── outputs.tf         # Post-deployment outputs
└── providers.tf       # Azure provider configuration
```

### Infrastructure Deployment

```bash
# Navigate to the Terraform folder
cd terraform

# Initialize Terraform
terraform init

# View planned changes
terraform plan

# Apply changes
terraform apply
```

### Deploying Docker Images to Azure Container Registry

Once the infrastructure is created, deploy your Docker images:

```bash
# Log in to Azure Container Registry
az acr login --name [ACR_NAME]

# Tag the images
docker tag scenario/service-java [ACR_NAME].azurecr.io/scenario/service-java:latest
docker tag scenario/service-python [ACR_NAME].azurecr.io/scenario/service-python:latest

# Push the images
docker push [ACR_NAME].azurecr.io/scenario/service-java:latest
docker push [ACR_NAME].azurecr.io/scenario/service-python:latest
```

### Deployment Verification

After deployment, you can access your application via the URL provided in the Terraform outputs:

```bash
# Display Terraform outputs
terraform output java_proxy_url
```

Verify that the `/proxy` route of the Java service correctly displays "Hello from Flask!" if the Python service is accessible.

### Resource Cleanup

To avoid unnecessary charges on Azure, remember to destroy the infrastructure when you're done:

```bash
terraform destroy
```

# DevOps Scenario: Part 4

## CI/CD Pipeline Deployment Automation

The pipeline has been modified to automatically include Docker image building and deployment to Azure infrastructure.

### Complete Pipeline Structure

```
stages:
  - compile
  - test
  - build
  - deploy
```

### Deployment Jobs

The pipeline now includes the following additional steps:

1. Docker image building
2. Pushing images to Azure Container Registry
3. Deploying services to Azure infrastructure

### Required Configuration

For the pipeline to connect and deploy to Azure, the following environment variables must be configured in GitLab CI/CD:

- `AZURE_CLIENT_ID`
- `AZURE_CLIENT_SECRET`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

### Accessing the Deployment

Once the pipeline completes successfully, the application is automatically deployed and accessible via the URL provided in the deployment job outputs.
