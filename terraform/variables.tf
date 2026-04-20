variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  default     = "centralus"
  description = "Azure location for the resources"
}

variable "app_name" {
  type        = string
  description = "Name of the Azure Web App"
}

variable "sku_name" {
  type        = string
  default     = "S1"
  description = "App Service Plan SKU"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to Azure resources"
}

variable "app_settings" {
  type        = map(string)
  default     = {}
  description = "Application settings for the App Service"
}
