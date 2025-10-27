# Kubernetes Migration Guide

This project has been migrated from Docker Compose to Kubernetes. Here's how to deploy and manage the application.

## Prerequisites

- Kubernetes cluster (minikube, kind, or full cluster)
- kubectl configured
- Docker for building images

## Architecture

The application consists of:
- **PostgreSQL Database**: Persistent data storage
- **Flask Server**: Python API server (2 replicas for HA)
- **Nginx UI**: Web interface with Nginx management capabilities

## Quick Start

1. **Deploy the application:**
   ```bash
   chmod +x deploy.sh
   ./deploy.sh
   ```

2. **Access the services:**
   - Nginx UI Admin Panel: http://localhost:30900
   - Nginx HTTP: http://localhost:30080
   - Nginx HTTPS: https://localhost:30443

3. **Default credentials:**
   - Nginx UI: admin/admin
   - PostgreSQL: admin/admin (database: hackme)

## Manual Deployment

If you prefer to deploy manually:

```bash
# Build the Flask server image
docker build -t hackme-flask-server:latest .

# Deploy in order
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/secrets.yaml
kubectl apply -f k8s/persistent-volumes.yaml
kubectl apply -f k8s/postgres.yaml
kubectl apply -f k8s/flask-server.yaml
kubectl apply -f k8s/nginx-ui.yaml
```

## Useful Commands

**Check deployment status:**
```bash
kubectl get pods -n hackme-app
kubectl get services -n hackme-app
```

**View logs:**
```bash
kubectl logs -f deployment/postgres -n hackme-app
kubectl logs -f deployment/flask-server -n hackme-app
kubectl logs -f deployment/nginx-ui -n hackme-app
```

**Port forwarding (alternative access):**
```bash
kubectl port-forward service/nginx-ui-service 9000:9000 -n hackme-app
kubectl port-forward service/flask-server-service 5000:5000 -n hackme-app
kubectl port-forward service/postgres-service 5432:5432 -n hackme-app
```

**Scale services:**
```bash
kubectl scale deployment flask-server --replicas=3 -n hackme-app
```

## Storage

The application uses persistent volumes for:
- PostgreSQL data (`/home/joel/Code/kubernetes/postgres`)
- Nginx configuration (`/home/joel/Code/kubernetes/webserver/nginx`)
- Nginx UI data (`/home/joel/Code/kubernetes/webserver/data`)

## Cleanup

To remove all resources:
```bash
chmod +x cleanup.sh
./cleanup.sh
```

## Key Changes from Docker Compose

1. **Networking**: Services communicate using Kubernetes DNS (e.g., `postgres-service:5432`)
2. **Storage**: Persistent Volumes replace Docker volume mounts
3. **Scaling**: Easy horizontal scaling with `kubectl scale`
4. **Health Checks**: Built-in liveness and readiness probes
5. **Resource Management**: CPU and memory limits/requests defined
6. **High Availability**: Flask server runs with 2 replicas

## Troubleshooting

**Pods not starting:**
```bash
kubectl describe pod [pod-name] -n hackme-app
```

**Service not accessible:**
```bash
kubectl describe service [service-name] -n hackme-app
```

**Check events:**
```bash
kubectl get events -n hackme-app --sort-by='.lastTimestamp'
```

## Configuration

- Database credentials are stored in Kubernetes secrets
- Environment variables are managed via ConfigMaps
- Application configuration can be modified in the respective YAML files