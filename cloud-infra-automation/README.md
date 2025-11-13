
# Cloud Infrastructure Automation

This project demonstrates an *end-to-end* DevOps setup: **Terraform (AWS EC2)** + **Docker** + **GitHub Actions (CI/CD)**.

## What it contains
- `terraform/` — Terraform configuration to provision an AWS EC2 instance and security group.
- `docker/` — Dockerfile for a simple static web app served by nginx.
- `app/` — Simple static HTML page for demonstration.
- `.github/workflows/deploy.yml` — GitHub Actions workflow to build/push Docker image and run Terraform to provision infra.

## Important notes BEFORE running
1. **This repository does NOT contain AWS credentials.** You must configure GitHub secrets or set local credentials.
2. Replace placeholder values (AMI, key pair name, Docker Hub repo) in `terraform/variables.tf` and the workflow before applying.
3. Terraform will create actual AWS resources if you run `terraform apply` with valid credentials — costs may apply. Use the AWS Free Tier or destroy resources after testing: `terraform destroy`.

## Quick local steps (test Docker image locally)
```bash
# Build docker image locally
docker build -t <your-dockerhub-username>/cloud-infra-demo:latest docker/
docker run --rm -p 8080:80 <your-dockerhub-username>/cloud-infra-demo:latest
# Open http://localhost:8080
```

## GitHub Actions secrets to add (Repository > Settings > Secrets)
- `DOCKERHUB_USERNAME` – your Docker Hub username
- `DOCKERHUB_TOKEN` – Docker Hub access token (or password)
- `AWS_ACCESS_KEY_ID` – AWS access key ID (with permissions to create EC2 & SG)
- `AWS_SECRET_ACCESS_KEY` – AWS secret access key
- `AWS_REGION` – AWS region (e.g., us-east-1)

## How to use
1. Update `terraform/variables.tf` (AMI, instance_type, key_name).
2. Commit & push to GitHub (main branch).
3. GitHub Actions workflow will build & push the Docker image, then run Terraform to provision an EC2 instance that pulls and runs the image.
