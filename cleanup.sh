#!/bin/bash

# Cleanup Kubernetes deployment

echo "Removing Kubernetes resources..."

kubectl delete -f k8s/nginx-ui.yaml
kubectl delete -f k8s/flask-server.yaml
kubectl delete -f k8s/postgres.yaml
kubectl delete -f k8s/persistent-volumes.yaml
kubectl delete -f k8s/secrets.yaml
kubectl delete -f k8s/namespace.yaml

echo "Cleanup complete!"

# Optionally remove Docker image
# docker rmi hackme-flask-server:latest