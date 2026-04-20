variable "resource_group_name" {
  type        = string
  description = "Name of the resource group for the App Service"
}

variable "location" {
  type        = string
  description = "Azure location for the App Service"
}

variable "app_name" {
  type        = string
  description = "Name of the App Service application"
}

variable "sku_name" {
  type        = string
  description = "SKU size for App Service Plan"
}

variable "app_settings" {
  type        = map(string)
  description = "App Service application settings"
}
