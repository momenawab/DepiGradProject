# Kubernetes Deployment Files

This directory contains all Kubernetes manifests for deploying MyShop.

## Files Overview

| File | Description |
|------|-------------|
| `namespace.yaml` | Creates the 'myshop' namespace |
| `secrets.yaml` | Database credentials (sensitive data) |
| `configmap.yaml` | PHP configuration settings |
| `persistent-volumes.yaml` | PVCs for MySQL data, images, and logs |
| `mysql-deployment.yaml` | MySQL database deployment |
| `web-deployment.yaml` | PHP-Apache web application deployment |
| `services.yaml` | Services for MySQL (ClusterIP) and Web (LoadBalancer) |

## Quick Deploy

```bash
# Deploy in order:
kubectl apply -f namespace.yaml
kubectl apply -f secrets.yaml
kubectl apply -f configmap.yaml
kubectl apply -f persistent-volumes.yaml
kubectl apply -f mysql-deployment.yaml
kubectl apply -f services.yaml
kubectl apply -f web-deployment.yaml
```

## Quick Deploy (All at once)

```bash
kubectl apply -f k8s/
```

## Verify Deployment

```bash
kubectl get all -n myshop
```

## Important Notes

1. **Update secrets.yaml**: Change default passwords before production deployment
2. **Update mysql-deployment.yaml**: Fix the hostPath volume mount (line 67)
3. **Update web-deployment.yaml**: Change image name if using a container registry
4. **Storage Class**: Ensure 'standard' storage class exists or change to your cluster's storage class

## Storage Classes

Check available storage classes:
```bash
kubectl get storageclass
```

If 'standard' doesn't exist, update all PVCs in `persistent-volumes.yaml` to use an available storage class.
