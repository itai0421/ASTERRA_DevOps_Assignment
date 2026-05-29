# Deployment Guide

## Prerequisites

- AWS account
- Terraform >= 1.6
- Docker
- AWS CLI
- GitHub repository with secrets configured

## Step 1 — Initialize Terraform

```bash
cd infrastructure
terraform init
terraform apply -auto-approve
docker build -t geopandas-app ./application
docker build -t gdal-microservice ./gdal-microservice
cd lambda-processor
./build.sh
git add .
git commit -m "deploy"
git push origin main
