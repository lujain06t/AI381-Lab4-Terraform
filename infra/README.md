# AI381 Lab 4 - Local Terraform Infrastructure

## Overview
This project uses Terraform to manage the AI381 Lab 3 API locally with Docker.

## Managed Resources
- Docker image: churn-api:local
- Container: ai381-lab4-terraform-api
- API URL: http://localhost:8001

## Configuration
- main.tf: Docker provider and resources.
- variables.tf: Configuration variables.
- outputs.tf: Deployment outputs.
- .terraform.lock.hcl: Provider version lock file.

## Deployment
Initialize Terraform:
terraform -chdir=infra init

Validate configuration:
terraform -chdir=infra validate

Review changes:
terraform -chdir=infra plan -var="docker_context=desktop-linux"

Deploy:
terraform -chdir=infra apply -var="docker_context=desktop-linux"

View outputs:
terraform -chdir=infra output

## Verification
Check running containers:
docker ps

Check API health:
Invoke-RestMethod http://localhost:8001/health

Expected status: ok

## Drift Detection
The container restart policy was manually changed to test Terraform drift detection.
Terraform detected the difference and restored the configured policy: unless-stopped.

## Destroy and Rebuild
Terraform destroy was tested successfully.
The infrastructure was then recreated successfully using Terraform apply.
The Lab 3 API and MLflow containers remained running.

## GitHub Actions
The terraform-local workflow checks formatting, initializes Terraform, validates the configuration, builds the Docker image, and runs Terraform Plan.
It does not automatically apply or destroy infrastructure.

## Deployment Target
Local Docker Engine.
Cloud deployment was not used, as approved by the instructor.
