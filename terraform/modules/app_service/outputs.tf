output "app_service_plan_id" {
  description = "The App Service Plan resource ID"
  value       = azurerm_service_plan.app_plan.id
}

output "default_hostname" {
  description = "The App Service default hostname"
  value       = azurerm_linux_web_app.app.default_hostname
}
