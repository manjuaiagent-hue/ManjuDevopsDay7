output "app_service_default_hostname" {
  description = "App Service hostname"
  value       = module.app_service.default_hostname
}

output "resource_group_name" {
  description = "Resource Group name"
  value       = azurerm_resource_group.main.name
}
