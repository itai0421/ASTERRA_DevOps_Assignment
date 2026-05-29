# System Architecture

## Overview

The system implements a geospatial data pipeline:

1. GeoJSON files are uploaded to S3.
2. S3 triggers a Lambda function.
3. Lambda validates the GeoJSON and inserts it into PostGIS.
4. A Dockerized application provides additional processing.
5. A GDAL microservice handles raster/vector conversions.
6. A public WordPress site is deployed on EC2.
7. CI/CD automates deployments.

## Architecture Diagram (Textual)


User → S3 → Lambda → RDS (PostGIS)
↓
Application (Docker)
↓
GDAL Microservice (Docker)
↓
S3 Output

Public User → WordPress EC2 → RDS

## Components

### S3
Stores incoming GeoJSON files.

### Lambda Processor
Triggered by S3, validates GeoJSON, inserts into PostGIS.

### RDS (PostGIS)
Stores geospatial data.

### Application (Docker)
Provides API for advanced processing.

### GDAL Microservice
Handles raster/vector conversions using GDAL.

### WordPress Public
Public-facing website hosted on EC2.

### CI/CD
Automates build, test, and deployment.
