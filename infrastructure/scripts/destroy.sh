#!/bin/bash
set -e

echo "⚠️ WARNING: This will destroy all infrastructure!"
read -p "Type 'yes' to continue: " confirm

if [ "$confirm" != "yes" ]; then
  echo "❌ Destroy cancelled."
  exit 1
fi

echo "🔥 Destroying infrastructure..."
terraform destroy -auto-approve

echo "🧹 Cleanup complete!"
