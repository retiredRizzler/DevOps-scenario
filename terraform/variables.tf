variable "location" {
  description = "Azure region"
  type        = string
  default     = "West Europe"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-scenario-devops"
}

variable "acr_name" {
  description = "Name of the Azure Container Registry"
  type        = string
  default     = "acrdevopsscenario"
}

variable "identity_name" {
  description = "Name of the user-assigned managed identity"
  type        = string
  default     = "devops-scenario-identity"
}

variable "service_plan_name" {
  description = "Name of the App Service plan"
  type        = string
  default     = "devops-scenario-plan"
}

variable "java_app_name" {
  description = "Name of the Java Web App"
  type        = string
  default     = "java-spring-service-58923"
}

variable "python_app_name" {
  description = "Name of the Python Web App"
  type        = string
  default     = "python-flask-service-58923"
}

variable "java_docker_image" {
  description = "Docker image name for Java service"
  type        = string
  default     = "scenario/service-java"
}

variable "python_docker_image" {
  description = "Docker image name for Python service"
  type        = string
  default     = "scenario/service-python"
}

variable "java_app_port" {
  description = "Port on which the Java app listens"
  type        = string
  default     = "8080"
}

variable "python_app_port" {
  description = "Port on which the Python app listens"
  type        = string
  default     = "5000"
}
