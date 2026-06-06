# Sar Mel Deployment Guide

This project follows a GitOps approach and is deployed on a Kubernetes cluster using ArgoCD.

> **Note:** This setup is for educational purposes only.

## Prerequisites

- Access to a Kubernetes cluster.
- ArgoCD installed on the cluster.
- AWS CLI and `kubectl` installed locally.

## Deployment Steps

### 1. Connect Git Repository in ArgoCD

Before deploying the applications, you must connect this Git repository to your ArgoCD instance.

1. Log in to your ArgoCD UI.
2. Go to **Settings** > **Repositories**.
3. Click **Connect Repo** and provide the repository URL: `https://gitlab.com/phonemyattayzarkyaw/k8s-deployment-sar-mel.git`.

### 2. Apply PostgreSQL Configuration

The backend application requires a PostgreSQL database. For the development environment, apply the provided configuration:

```bash
kubectl apply -f infra/postgres-dev.yaml
```

### 3. Create Image Pull Secret

The application images are stored in a private ECR registry. To allow Kubernetes to pull these images, you need to create an image pull secret.

1. Export your AWS credentials in your shell:
   ```bash
   export AWS_ACCESS_KEY_ID=your_access_key_id
   export AWS_SECRET_ACCESS_KEY=your_secret_access_key
   export AWS_REGION=ap-southeast-1
   ```
2. Run the provided script to create/refresh the secret:
   ```bash
   bash infra/create-ecr-secret.sh
   ```

### 4. Deploy Applications via App-of-Apps

Finally, apply the App-of-Apps file to deploy all components (backend and frontend):

```bash
kubectl apply -f argocd/app-of-apps.yaml
```

ArgoCD will automatically detect the application definitions in `argocd/applications/` and start the synchronization process.
