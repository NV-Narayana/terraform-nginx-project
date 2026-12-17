#!/usr/bin/env bash
set -euo pipefail

ENVIRONMENT="${1:-development}"
VALID_ENVS=("development" "staging" "production")

if [[ ! " ${VALID_ENVS[*]} " =~ " ${ENVIRONMENT} " ]]; then
  echo "Usage: $0 [development|staging|production]"
  exit 1
fi

cd "$(dirname "$0")/../environments/${ENVIRONMENT}"
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
echo "Review the plan, then run: terraform apply tfplan"
