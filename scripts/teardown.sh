#!/usr/bin/env bash
set -euo pipefail

ENVIRONMENT="${1:-development}"
VALID_ENVS=("development" "staging" "production")

if [[ ! " ${VALID_ENVS[*]} " =~ " ${ENVIRONMENT} " ]]; then
  echo "Usage: $0 [development|staging|production]"
  exit 1
fi

cd "$(dirname "$0")/../environments/${ENVIRONMENT}"
echo "WARNING: This will destroy resources in ${ENVIRONMENT}."
read -r -p "Type DESTROY to continue: " CONFIRM
if [[ "${CONFIRM}" == "DESTROY" ]]; then
  terraform destroy
else
  echo "Cancelled."
fi
