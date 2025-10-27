# Hackme Application - Docker to Kubernetes Migration

This project demonstrates the migration of a multi-service application from Docker Compose to Kubernetes. The application consists of a Python Flask API server, Nginx with Nginx UI for web management, and PostgreSQL database.

## 🏗️ Architecture

- **Flask Server**: Python API with CORS support (2 replicas for HA)
- **Nginx UI**: Web-based Nginx management interface
- **PostgreSQL**: Database backend (Alpine-based)

## 🚀 Quick Start

### Prerequisites

- Docker
- kubectl
- Kind (Kubernetes in Docker)

### Deploy with Kind

```bash
# Clone the repository
git clone https://github.com/AllNamesRTaken/hackme-k8s.git
cd hackme-k8s

# Deploy everything with Kind
./deploy-kind.sh

# Access the services
kubectl port-forward service/nginx-ui-service 9001:9000 -n hackme-app
kubectl port-forward service/flask-server-service 5000:5000 -n hackme-app
```

### Deploy with Minikube (Alternative)

```bash
# Deploy with Minikube
./deploy.sh

# Check status
./status.sh
```

## 📁 Project Structure

```
├── docker-compose.yml          # Original Docker Compose (reference)
├── Dockerfile                  # Flask server container
├── server/                     # Python Flask application
│   ├── requirements.txt
│   └── source/
│       └── server.py
├── k8s/                        # Kubernetes manifests
│   ├── namespace.yaml
│   ├── secrets.yaml
│   ├── persistent-volumes.yaml
│   ├── postgres.yaml
│   ├── flask-server.yaml
│   ├── nginx-ui.yaml
│   ├── postgres-kind.yaml      # Kind-specific PostgreSQL
│   ├── nginx-ui-kind.yaml      # Kind-specific Nginx UI
│   └── kustomization.yaml
├── deploy.sh                   # Minikube deployment script
├── deploy-kind.sh              # Kind deployment script  
├── cleanup.sh                  # Resource cleanup
├── status.sh                   # Status monitoring
└── KUBERNETES_README.md        # Detailed migration guide
```

## 🔧 Available Scripts

| Script | Description |
|--------|-------------|
| `./deploy-kind.sh` | Deploy with Kind (recommended) |
| `./deploy.sh` | Deploy with Minikube |
| `./deploy-kustomize.sh` | Deploy using Kustomize |
| `./cleanup.sh` | Remove all Kubernetes resources |
| `./status.sh` | Check deployment status |

## 🌐 Service Access

### Nginx UI Admin Panel
```bash
kubectl port-forward service/nginx-ui-service 9001:9000 -n hackme-app
# Access: http://localhost:9001
# Credentials: admin/admin
```

### Flask API
```bash
kubectl port-forward service/flask-server-service 5000:5000 -n hackme-app
# Access: http://localhost:5000
# Endpoints:
#   GET  /          - Health check
#   POST /login     - Authentication (admin/password)
```

### PostgreSQL Database
```bash
kubectl port-forward service/postgres-service 5432:5432 -n hackme-app
# Connection: localhost:5432
# Credentials: admin/admin
# Database: hackme
```

## 🔍 Monitoring & Troubleshooting

### Check Pod Status
```bash
kubectl get pods -n hackme-app
kubectl get services -n hackme-app
```

### View Logs
```bash
kubectl logs -f deployment/flask-server -n hackme-app
kubectl logs -f deployment/nginx-ui -n hackme-app
kubectl logs -f deployment/postgres -n hackme-app
```

### Scale Services
```bash
kubectl scale deployment flask-server --replicas=3 -n hackme-app
```

## 🔄 Migration from Docker Compose

This project was migrated from Docker Compose to Kubernetes with the following improvements:

### ✅ Benefits Added

- **High Availability**: Flask server runs with 2 replicas
- **Health Checks**: Liveness and readiness probes
- **Resource Management**: CPU/memory limits and requests
- **Service Discovery**: Components communicate via Kubernetes DNS
- **Auto-healing**: Pods restart automatically on failure
- **Scalability**: Easy horizontal scaling
- **Security**: Credentials stored as Kubernetes secrets
- **Persistent Storage**: Data survives pod restarts

### 📋 Key Changes

1. **Networking**: Services communicate using Kubernetes DNS
2. **Storage**: Persistent Volumes replace Docker volume mounts
3. **Configuration**: ConfigMaps and Secrets for environment variables
4. **Load Balancing**: Built-in service load balancing
5. **Monitoring**: Native Kubernetes health checks

## 🛠️ Development

### Building the Flask Image
```bash
docker build -t hackme-flask-server:latest .
```

### Using Kind Development Environment
```bash
# Load image into Kind cluster
kind load docker-image hackme-flask-server:latest --name hackme-cluster
```

### Updating Deployments
```bash
kubectl apply -f k8s/
kubectl rollout restart deployment/flask-server -n hackme-app
```

## 📊 Resource Requirements

| Service | CPU Request | Memory Request | CPU Limit | Memory Limit |
|---------|-------------|----------------|-----------|--------------|
| Flask Server | 100m | 128Mi | 200m | 256Mi |
| Nginx UI | 200m | 256Mi | 400m | 512Mi |
| PostgreSQL | 250m | 256Mi | 500m | 512Mi |

## 🔐 Security

- Database credentials stored in Kubernetes secrets
- No hardcoded passwords in manifests
- Network policies can be added for service isolation
- Resource limits prevent resource exhaustion

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with both Kind and Minikube
5. Submit a pull request

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 🆘 Support

If you encounter issues:

1. Check the troubleshooting section in `KUBERNETES_README.md`
2. Review pod logs using `kubectl logs`
3. Verify cluster status with `./status.sh`
4. Open an issue on GitHub

## 🎯 Future Enhancements

- [ ] Helm charts for easier deployment
- [ ] Ingress controller for external access
- [ ] Monitoring with Prometheus/Grafana
- [ ] CI/CD pipeline integration
- [ ] Network policies for security
- [ ] Backup strategies for PostgreSQL