# Sar Mel Helm Deployment Guide

See [../README.md](../README.md) for full GitOps documentation.

## Charts

| Chart | Path | Port | Notes |
|-------|------|------|-------|
| Backend | `helm/sar-mel-backend` | 8000 | FastAPI, Alembic migrations, upload PVC |
| Frontend | `helm/sar-mel-frontend` | 80 → 8080 | nginx, proxies `/api` to backend |

## Quick start (dev)

```bash
kubectl apply -f ../examples/postgres-dev.yaml

helm upgrade --install sar-mel-backend ../helm/sar-mel-backend \
  -n sar-mel-dev --create-namespace \
  -f ../helm/sar-mel-backend/values-dev.yaml

helm upgrade --install sar-mel-frontend ../helm/sar-mel-frontend \
  -n sar-mel-dev \
  -f ../helm/sar-mel-frontend/values-dev.yaml
```

Replace `registry.example.com` and GitLab repo URLs before production use.
