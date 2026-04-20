#!/usr/bin/env pwsh
# Initialize Azure credentials for Terraform
# This script exports credentials that Terraform can use

$ctx = Get-AzContext
if (-not $ctx) {
    throw "Not authenticated to Azure"
}

# Get access token that Terraform might need
try {
    $token = Get-AzAccessToken -AsSecureString
    $tokenPlain = ConvertFrom-SecureString $token -AsPlainText
} catch {
    Write-Host "Could not get access token: $_"
}

# Export each Principal details if applicable
$principal = $ctx.Account

Write-Host "PowerShell Azure Context:"
Write-Host "  Account ID: $($principal.Id)"
Write-Host "  Account Type: $($principal.Type)"
Write-Host "  Subscription: $($ctx.Subscription.Name)"
Write-Host "  Subscription ID: $($ctx.Subscription.Id)"
Write-Host "  Tenant ID: $($ctx.Tenant.Id)`n"

# Export environment variables
$env:ARM_SUBSCRIPTION_ID = $ctx.Subscription.Id
$env:ARM_TENANT_ID = $ctx.Tenant.Id
$env:ARM_SKIP_PROVIDER_REGISTRATION = "false"

# For user principal, we typically use device code auth in Terraform
# But we'll use ARM_USE_OIDC as an indicator
$env:ARM_USE_OIDC = "false"

Write-Host "Environment variables exported for Terraform."
Write-Host "You can now run: terraform plan`n"
