#!/usr/bin/env bash
# Create or refresh ECR imagePullSecret for Sar Mel backend (and frontend).
# Usage: ./create-ecr-secret.sh [namespace]

set -euo pipefail

NAMESPACE="${1:-sar-mel-dev}"
AWS_REGION="${AWS_REGION:-ap-southeast-1}"
ECR_REGISTRY="474668404370.dkr.ecr.ap-southeast-1.amazonaws.com"
SECRET_NAME="ecr-registry-credentials"

if ! command -v aws >/dev/null 2>&1; then
  echo "aws CLI is required" >&2
  exit 1
fi

if ! command -v kubectl >/dev/null 2>&1; then
  echo "kubectl is required" >&2
  exit 1
fi

kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

kubectl create secret docker-registry "$SECRET_NAME" \
  --namespace "$NAMESPACE" \
  --docker-server="$ECR_REGISTRY" \
  --docker-username=AWS \
  --docker-password="$(aws ecr get-login-password --region "$AWS_REGION")" \
  --dry-run=client -o yaml | kubectl apply -f -

echo "Secret $SECRET_NAME created/updated in namespace $NAMESPACE"
echo "Note: ECR tokens expire after ~12 hours. Re-run this script or use a CronJob for production."

