#!/bin/bash

# Alternative deployment using Kustomize

echo "Building Flask server Docker image..."
docker build -t hackme-flask-server:latest .

echo "Deploying application using Kustomize..."
kubectl apply -k k8s/

echo "Waiting for deployments to be ready..."
kubectl wait --for=condition=available deployment --all -n hackme-app --timeout=300s

echo ""
echo "Deployment complete!"
echo ""
echo "Services:"
echo "- Nginx UI Admin: http://localhost:30900"
echo "- Nginx HTTP: http://localhost:30080" 
echo "- Nginx HTTPS: https://localhost:30443"
echo ""
echo "Check status: kubectl get all -n hackme-app"