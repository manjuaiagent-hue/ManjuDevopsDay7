# Terraform Demo

This folder contains Azure infrastructure provisioning for the demo app.

## What it provisions

- Azure Resource Group
- Azure App Service Plan (Linux)
- Azure Linux Web App with Python runtime

## How to use

1. Configure an Azure service connection in Azure DevOps and set `azureServiceConnection`.
2. Run from the repository root in Azure DevOps or locally:
   - `terraform init`
   - `terraform plan -var-file=terraform/environments/dev.tfvars`
   - `terraform apply -auto-approve -var-file=terraform/environments/dev.tfvars`
3. For production:
   - `terraform plan -var-file=terraform/environments/prod.tfvars`
   - `terraform apply -auto-approve -var-file=terraform/environments/prod.tfvars`

## Notes

- The app settings include a health URL used by the health inspection automation.
- The Terraform code is modularized with `modules/app_service`.
