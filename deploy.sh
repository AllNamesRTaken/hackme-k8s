#!/bin/bash

# Build and Deploy Kubernetes Application

echo "=== Starting Kubernetes Deployment ==="

# Clean up any existing cluster
echo "Cleaning up any existing minikube cluster..."
sudo minikube delete 2>/dev/null || true

# Start minikube cluster
echo "Starting minikube cluster..."
sudo minikube start --driver=docker --force

# Wait for cluster to be ready
echo "Waiting for cluster to be ready..."
sleep 10

# Check cluster status
echo "Checking cluster status..."
sudo kubectl get nodes || {
    echo "Cluster not ready, waiting more..."
    sleep 15
    sudo kubectl get nodes
}

echo "Building Flask server Docker image..."
# Use minikube's docker environment
eval $(sudo minikube docker-env)
sudo docker build -t hackme-flask-server:latest .

echo "Creating namespace..."
sudo kubectl apply -f k8s/namespace.yaml --validate=false

echo "Creating secrets..."
sudo kubectl apply -f k8s/secrets.yaml --validate=false

echo "Creating persistent volumes..."
sudo kubectl apply -f k8s/persistent-volumes.yaml --validate=false

echo "Deploying PostgreSQL..."
sudo kubectl apply -f k8s/postgres.yaml --validate=false

echo "Waiting for PostgreSQL to be ready..."
sleep 15

echo "Deploying Flask server..."
sudo kubectl apply -f k8s/flask-server.yaml --validate=false

echo "Waiting for Flask server to be ready..."
sleep 15

echo "Deploying Nginx UI..."
sudo kubectl apply -f k8s/nginx-ui.yaml --validate=false

echo "Waiting for Nginx UI to be ready..."
sleep 15

echo ""
echo "=== Deployment Complete! ==="
echo ""
echo "Getting service information..."
sudo kubectl get all -n hackme-app

echo ""
echo "To access services, use:"
echo "- Get service URLs: sudo minikube service list"
echo "- Nginx UI Admin: sudo minikube service nginx-ui-service -n hackme-app --url"
echo "- Check pods: sudo kubectl get pods -n hackme-app"
echo "- View logs: sudo kubectl logs -f deployment/[deployment-name] -n hackme-app"
echo ""
echo "If services aren't accessible, try:"
echo "sudo kubectl port-forward service/nginx-ui-service 9000:9000 -n hackme-app"