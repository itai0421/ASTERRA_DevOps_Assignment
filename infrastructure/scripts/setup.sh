#!/bin/bash
set -e

echo "🚀 Initializing Terraform..."
terraform init

echo "📦 Validating configuration..."
terraform validate

echo "⚙️ Applying infrastructure..."
terraform apply -auto-approve

echo "✅ Deployment complete!"
