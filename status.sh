#!/bin/bash

# Monitoring script for the Kubernetes deployment

echo "=== Hackme Application Status ==="
echo ""

echo "Namespace:"
kubectl get namespace hackme-app 2>/dev/null || echo "Namespace not found"
echo ""

echo "Pods:"
kubectl get pods -n hackme-app -o wide
echo ""

echo "Services:"
kubectl get services -n hackme-app
echo ""

echo "Persistent Volumes:"
kubectl get pv | grep hackme-app || echo "No persistent volumes found"
echo ""

echo "Persistent Volume Claims:"
kubectl get pvc -n hackme-app
echo ""

echo "Deployments:"
kubectl get deployments -n hackme-app
echo ""

echo "Recent Events:"
kubectl get events -n hackme-app --sort-by='.lastTimestamp' | tail -10
echo ""

echo "=== Service URLs ==="
echo "Nginx UI Admin: http://localhost:30900"
echo "Nginx HTTP: http://localhost:30080"
echo "Nginx HTTPS: https://localhost:30443"
echo ""

echo "=== Useful Commands ==="
echo "View logs: kubectl logs -f deployment/[name] -n hackme-app"
echo "Shell into pod: kubectl exec -it [pod-name] -n hackme-app -- /bin/sh"
echo "Port forward: kubectl port-forward service/[service-name] [local-port]:[service-port] -n hackme-app"