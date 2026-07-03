#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
SENSITIVE_VALUES="$DIR/values.production.sensitive.yaml"

if [[ ! -f "$SENSITIVE_VALUES" ]]; then
  echo "Missing sensitive values: $SENSITIVE_VALUES" >&2
  echo "Copy Grafana Cloud credentials into values.production.sensitive.yaml before deploying." >&2
  exit 1
fi

helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

helm -n monitoring upgrade --install grafana-k8s-monitoring grafana/k8s-monitoring \
  --version 3.3.0 \
  --create-namespace \
  -f "$DIR/values.yaml" \
  -f "$SENSITIVE_VALUES"
