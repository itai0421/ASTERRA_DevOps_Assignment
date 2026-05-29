# Asterra DevOps Assignment

This project implements a full geospatial processing pipeline on AWS:

- S3 ingestion of GeoJSON files
- Lambda processor that validates and stores data in PostGIS
- Dockerized application for advanced processing
- GDAL microservice for raster/vector conversions
- WordPress public site on EC2
- Full IaC using Terraform
- CI/CD using GitHub Actions

## Repository Structure

infrastructure/     # Terraform IaC
application/        # Dockerized GeoJSON processor
lambda-processor/   # Lambda triggered by S3
gdal-microservice/  # GDAL-based microservice
wordpress-public/   # Public WordPress EC2
cicd/               # GitHub Actions pipelines
docs/               # Documentation

## Main Technologies

- AWS (S3, Lambda, RDS, EC2, ECR, VPC)
- Terraform
- Docker
- Python (Flask, GeoJSON, Psycopg2)
- GDAL
- GitHub Actions

## How to Deploy

See `docs/deployment.md`.
