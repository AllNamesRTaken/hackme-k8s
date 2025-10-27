#!/bin/bash

# Alternative deployment using Kind (Kubernetes in Docker)

echo "=== Kubernetes Deployment with Kind ==="

# Check if kind is installed
if ! command -v kind &> /dev/null; then
    echo "Installing kind..."
    [ $(uname -m) = x86_64 ] && curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.25.0/kind-linux-amd64
    chmod +x ./kind
    sudo mv ./kind /usr/local/bin/kind
fi

# Delete any existing cluster
echo "Cleaning up any existing kind cluster..."
sudo kind delete cluster --name hackme-cluster 2>/dev/null || true

# Create kind cluster
echo "Creating kind cluster..."
sudo kind create cluster --name hackme-cluster

# Set kubectl context
echo "Setting kubectl context..."
sudo kubectl config use-context kind-hackme-cluster

# Wait for cluster to be ready
echo "Waiting for cluster to be ready..."
sudo kubectl wait --for=condition=Ready nodes --all --timeout=300s

echo "Building Flask server Docker image..."
sudo docker build -t hackme-flask-server:latest .

# Load image into kind cluster
echo "Loading image into kind cluster..."
sudo kind load docker-image hackme-flask-server:latest --name hackme-cluster

echo "Creating namespace..."
sudo kubectl apply -f k8s/namespace.yaml

echo "Creating secrets..."
sudo kubectl apply -f k8s/secrets.yaml

echo "Creating persistent volumes..."
sudo kubectl apply -f k8s/persistent-volumes-kind.yaml

echo "Deploying PostgreSQL..."
sudo kubectl apply -f k8s/postgres-kind.yaml

echo "Waiting for PostgreSQL to be ready..."
sudo kubectl wait --for=condition=available deployment/postgres -n hackme-app --timeout=30s

echo "Deploying Flask server..."
sudo kubectl apply -f k8s/flask-server.yaml

echo "Waiting for Flask server to be ready..."
sudo kubectl wait --for=condition=available deployment/flask-server -n hackme-app --timeout=30s

echo "Deploying Nginx UI..."
sudo kubectl apply -f k8s/nginx-ui-kind.yaml

echo "Waiting for Nginx UI to be ready..."
sudo kubectl wait --for=condition=available deployment/nginx-ui -n hackme-app --timeout=30s

echo ""
echo "=== Deployment Complete! ==="
echo ""
echo "Getting service information..."
sudo kubectl get all -n hackme-app

echo ""
echo "To access services:"
echo "- Check pods: sudo kubectl get pods -n hackme-app"
echo "- Port forward Nginx UI: sudo kubectl port-forward service/nginx-ui-service 9000:9000 -n hackme-app"
echo "- Port forward Flask API: sudo kubectl port-forward service/flask-server-service 5000:5000 -n hackme-app"
echo "- View logs: sudo kubectl logs -f deployment/[deployment-name] -n hackme-app"
echo ""