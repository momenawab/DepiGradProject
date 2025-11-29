#!/bin/bash

# MyShop Deployment Script
# This script helps you deploy MyShop to Kubernetes

set -e

echo "======================================"
echo "   MyShop Kubernetes Deployment"
echo "======================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null; then
    print_error "kubectl is not installed. Please install kubectl first."
    exit 1
fi

print_success "kubectl is installed"

# Check if connected to a cluster
if ! kubectl cluster-info &> /dev/null; then
    print_error "Not connected to a Kubernetes cluster. Please configure kubectl."
    exit 1
fi

print_success "Connected to Kubernetes cluster"

echo ""
echo "Starting deployment..."
echo ""

# Step 1: Create namespace
echo "1. Creating namespace..."
kubectl apply -f k8s/namespace.yaml
print_success "Namespace created"

# Step 2: Create secrets
echo ""
echo "2. Creating secrets..."
print_warning "Remember to update passwords in k8s/secrets.yaml for production!"
kubectl apply -f k8s/secrets.yaml
print_success "Secrets created"

# Step 3: Create ConfigMap
echo ""
echo "3. Creating ConfigMap..."
kubectl apply -f k8s/configmap.yaml
print_success "ConfigMap created"

# Step 4: Create Persistent Volume Claims
echo ""
echo "4. Creating Persistent Volume Claims..."
kubectl apply -f k8s/persistent-volumes.yaml
print_success "PVCs created"

# Wait for PVCs to be bound
echo "   Waiting for PVCs to be bound..."
kubectl wait --for=jsonpath='{.status.phase}'=Bound pvc/mysql-pvc -n myshop --timeout=60s || print_warning "MySQL PVC not bound yet"
kubectl wait --for=jsonpath='{.status.phase}'=Bound pvc/myshop-images-pvc -n myshop --timeout=60s || print_warning "Images PVC not bound yet"
kubectl wait --for=jsonpath='{.status.phase}'=Bound pvc/myshop-logs-pvc -n myshop --timeout=60s || print_warning "Logs PVC not bound yet"

# Step 5: Deploy MySQL
echo ""
echo "5. Deploying MySQL..."
kubectl apply -f k8s/mysql-deployment.yaml
print_success "MySQL deployment created"

# Step 6: Create Services
echo ""
echo "6. Creating Services..."
kubectl apply -f k8s/services.yaml
print_success "Services created"

# Wait for MySQL to be ready
echo "   Waiting for MySQL to be ready (this may take a minute)..."
kubectl wait --for=condition=ready pod -l app=mysql -n myshop --timeout=300s
print_success "MySQL is ready"

# Step 7: Deploy Web Application
echo ""
echo "7. Deploying Web Application..."
kubectl apply -f k8s/web-deployment.yaml
print_success "Web application deployment created"

# Wait for web app to be ready
echo "   Waiting for web application to be ready..."
kubectl wait --for=condition=ready pod -l app=myshop-web -n myshop --timeout=300s
print_success "Web application is ready"

echo ""
echo "======================================"
echo "   Deployment Complete!"
echo "======================================"
echo ""

# Show deployment status
echo "Deployment Status:"
kubectl get all -n myshop

echo ""
echo "Access Information:"
echo "-------------------"

# Get service information
SERVICE_TYPE=$(kubectl get svc myshop-web-service -n myshop -o jsonpath='{.spec.type}')

if [ "$SERVICE_TYPE" = "LoadBalancer" ]; then
    echo "Service Type: LoadBalancer"
    echo "Waiting for external IP assignment..."
    kubectl get svc myshop-web-service -n myshop -w &
    WATCH_PID=$!
    sleep 5
    kill $WATCH_PID 2>/dev/null || true

    EXTERNAL_IP=$(kubectl get svc myshop-web-service -n myshop -o jsonpath='{.status.loadBalancer.ingress[0].ip}')
    if [ -z "$EXTERNAL_IP" ]; then
        EXTERNAL_IP=$(kubectl get svc myshop-web-service -n myshop -o jsonpath='{.status.loadBalancer.ingress[0].hostname}')
    fi

    if [ -n "$EXTERNAL_IP" ]; then
        print_success "Access your application at: http://$EXTERNAL_IP"
    else
        print_warning "External IP not assigned yet. Run: kubectl get svc -n myshop"
    fi
elif [ "$SERVICE_TYPE" = "NodePort" ]; then
    NODE_PORT=$(kubectl get svc myshop-web-service -n myshop -o jsonpath='{.spec.ports[0].nodePort}')
    print_success "Access your application at: http://<node-ip>:$NODE_PORT"
fi

echo ""
echo "Useful Commands:"
echo "  View pods:     kubectl get pods -n myshop"
echo "  View logs:     kubectl logs -f -l app=myshop-web -n myshop"
echo "  Scale app:     kubectl scale deployment myshop-web --replicas=3 -n myshop"
echo "  Delete all:    kubectl delete namespace myshop"
echo ""
