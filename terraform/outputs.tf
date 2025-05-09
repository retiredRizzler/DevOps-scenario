output "container_registry_login_server" {
  description = "Adresse du registre ACR"
  value       = azurerm_container_registry.acr.login_server
}

output "resource_group_name" {
  description = "Nom du groupe de ressources"
  value       = azurerm_resource_group.rg.name
}

output "java_app_url" {
  description = "URL du service Java Spring Boot"
  value       = "https://${azurerm_linux_web_app.java_app.default_hostname}"
}

output "java_proxy_url" {
  description = "URL pour la route proxy du service Java"
  value       = "https://${azurerm_linux_web_app.java_app.default_hostname}/proxy"
}

output "python_app_url" {
  description = "URL du service Python Flask"
  value       = "https://${azurerm_linux_web_app.python_app.default_hostname}"
}

output "python_api_message_url" {
  description = "URL de l'API message du service Python"
  value       = "https://${azurerm_linux_web_app.python_app.default_hostname}/api/message"
}
