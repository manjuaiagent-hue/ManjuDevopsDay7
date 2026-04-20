terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0.0"
    }
  }
}

# Get subscription ID from environment or use default
locals {
  subscription_id = "99327f94-1d70-4d36-bb00-9196a44dbcd6"
}

provider "azurerm" {
  features {}
  
  subscription_id = local.subscription_id
  
  # Terraform will use Azure CLI when available
  # For PowerShell-only auth, see deploy script for setup instructions
}
