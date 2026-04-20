# Quick setup script for Terraform deployment
# Usage: . ./setup-and-deploy.ps1

$ErrorActionPreference = 'Stop'

# Get Azure context
$ctx = Get-AzContext
Write-Host "=== Azure Context ===" 
Write-Host "Account: $($ctx.Account.Id)"
Write-Host "Subscription: $($ctx.Subscription.Name)"
Write-Host "Subscription ID: $($ctx.Subscription.Id)"
Write-Host ""

# Navigate to terraform directory
$tfDir = "C:\Users\ac66610\OneDrive - Lumen\Documents\DevOpsDay 7\terraform"
Set-Location $tfDir
Write-Host "Working directory: $(Get-Location)"
Write-Host ""

# Set environment variables for Terraform
$env:ARM_SUBSCRIPTION_ID = $ctx.Subscription.Id
$env:ARM_TENANT_ID = $ctx.Tenant.Id
$env:ARM_USE_MSI = 'false'
$env:ARM_SKIP_PROVIDER_REGISTRATION = 'true'

Write-Host "=== Deployment Instructions ===" 
Write-Host ""
Write-Host "Step 1: Plan DEV environment"
Write-Host "  Command: terraform plan -var-file=environments/dev.tfvars"
Write-Host ""
Write-Host "Step 2: Apply DEV environment" 
Write-Host "  Command: terraform apply -auto-approve -var-file=environments/dev.tfvars"
Write-Host ""
Write-Host "Step 3: Plan PROD environment"
Write-Host "  Command: terraform plan -var-file=environments/prod.tfvars"
Write-Host ""
Write-Host "Step 4: Apply PROD environment"
Write-Host "  Command: terraform apply -auto-approve -var-file=environments/prod.tfvars"
Write-Host ""
Write-Host "Your environment is now ready. You can run the commands above."
Write-Host ""

# Try to run a simple terraform version check
terraform version
