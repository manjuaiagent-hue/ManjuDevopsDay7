# DevOps Release Pipeline Demo

This demo project showcases a complete release pipeline workflow with:

- Create a Release Pipeline
- Explore release strategy recommendations
- Configure and provision environments
- Manage and modularize tasks and templates
- Automate inspection of health
- Provision infrastructure via Terraform
- Deploy a Docker-ready Python app to Azure App Service

## Project Structure

- `azure-pipelines.yml` — root Azure DevOps pipeline configuration
- `templates/` — reusable pipeline steps and Terraform template
- `terraform/` — Azure Terraform infrastructure code
- `scripts/` — environment provisioning and health-check automation
- `environments/` — pipeline and app environment configuration files
- `app/` — sample Python web app with Docker support

## Azure DevOps Setup

1. Push this repository to GitHub:
   - `https://github.com/manjuaiagent-hue/ManjuDevopsDay7`
2. In Azure DevOps portal (`https://dev.azure.com/mylearningdevops4u/My-first-Project`):
   - Create a new pipeline
   - Connect to the GitHub repo
   - Use the existing YAML file `azure-pipelines.yml`
3. Create an Azure service connection and set the pipeline variable `azureServiceConnection` to the service connection name.
4. Run the pipeline.

## Terraform Demo App

- `terraform/` contains Azure provisioning code
- `terraform/modules/app_service` provisions an Azure Linux Web App and App Service Plan
- `terraform/environments/dev.tfvars` and `terraform/environments/prod.tfvars` hold environment-specific values
- `app/Dockerfile` makes the app container-ready for real deployment scenarios

## Pipeline Stages

- `Build` — installs dependencies and validates the app
- `Release` — displays release strategy recommendations
- `ProvisionDevInfra` — provisions dev infrastructure via Terraform
- `DeployDev` — deploys the application to Dev
- `ProvisionProdInfra` — provisions prod infrastructure via Terraform
- `DeployProd` — deploys to Prod and runs health inspection

## How to use

1. Open the repository in Azure DevOps and run `azure-pipelines.yml`.
2. Set up the Azure service connection and pipeline variables.
3. Review the Terraform plan and apply steps under the provision stages.
4. Use `terraform/README.md` for local Terraform commands.

## Notes

- The health inspection script is `scripts/run_health_check.py`.
- The provisioning template is `templates/terraform-template.yml`.
- The demo app is a Flask app with a `/health` endpoint.
- This repository is ready to be connected to Azure DevOps and GitHub for a working demo.
