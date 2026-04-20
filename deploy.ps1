#!/usr/bin/env pwsh
param(
    [string]$Environment = 'dev',
    [string]$Action = 'plan'
)

$ErrorActionPreference = 'Stop'
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TfDir = Join-Path $ScriptDir "terraform"
Set-Location $TfDir

Write-Host "`n=========================================" 
Write-Host "    TERRAFORM - $($Environment.ToUpper())"
Write-Host "=========================================`n"

$ctx = Get-AzContext
if (-not $ctx) {
    Write-Host "ERROR: Not authenticated to Azure"
    exit 1
}

Write-Host "Account: $($ctx.Account.Id)"
Write-Host "Subscription: $($ctx.Subscription.Name)"
Write-Host "Subscription ID: $($ctx.Subscription.Id)`n"

$env:AZURE_SUBSCRIPTION_ID = $ctx.Subscription.Id
$env:AZURE_TENANT_ID = $ctx.Tenant.Id
$env:ARM_USE_OIDC = 'false'

Write-Host "Validating Terraform..."
terraform validate

if ($Action -eq 'plan') {
    Write-Host "`nPlanning $Environment environment..."
    terraform plan -var-file="environments/$Environment.tfvars"
}
elseif ($Action -eq 'apply') {
    Write-Host "`nApplying $Environment environment..."
    terraform apply -auto-approve -var-file="environments/$Environment.tfvars"
}
elseif ($Action -eq 'destroy') {
    Write-Host "`nDestroying $Environment environment..."
    terraform destroy -auto-approve -var-file="environments/$Environment.tfvars"
}

Write-Host "`n======== COMPLETED ========`n"
