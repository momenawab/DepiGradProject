# 🚀 MyShop DevOps Architecture & Implementation Guide

This document provides a comprehensive overview of the DevOps infrastructure implemented for the MyShop e-commerce application. It details the cloud architecture, automation pipelines, and monitoring strategies used to create a production-ready environment on AWS.

---

## 🏗️ 1. Project Overview

**MyShop** is a PHP-based e-commerce application that has been modernized from a monolithic structure to a containerized, cloud-native architecture.

### **Key Achievements**
- **Cloud-Native Transformation:** Migrated from local hosting to AWS Elastic Kubernetes Service (EKS).
- **Infrastructure as Code (IaC):** 100% of infrastructure provisioned using Terraform.
- **Automated CI/CD:** Zero-touch deployment pipeline using Jenkins.
- **High Availability:** Multi-AZ deployment with auto-scaling capabilities.
- **Observability:** Full monitoring stack with Prometheus and Grafana.

---

## ☁️ 2. Cloud Infrastructure (AWS & Terraform)

We utilized **Terraform** to provision a modular, scalable infrastructure on AWS.

### **Architecture Components**

| Component | Service | Description |
|-----------|---------|-------------|
| **Compute** | **Amazon EKS** | Managed Kubernetes cluster (v1.28) running on EC2 worker nodes. |
| **Database** | **Amazon RDS** | Managed MySQL 8.0 database, Multi-AZ for high availability. |
| **Networking** | **Amazon VPC** | Custom VPC with public/private subnets, NAT Gateways, and Internet Gateways. |
| **Storage** | **Amazon S3** | Buckets for storing product images and application logs. |
| **Registry** | **Amazon ECR** | Private container registry for storing secure Docker images. |
| **Security** | **IAM & Security Groups** | Least-privilege access control and strict firewall rules. |

### **Terraform Structure**
The infrastructure is organized into reusable modules:
```
terraform/
├── environments/dev/       # Environment-specific configuration
└── modules/
    ├── vpc/                # Network infrastructure
    ├── eks/                # Kubernetes cluster & nodes
    ├── rds/                # Database instance
    ├── s3/                 # Storage buckets
    ├── ecr/                # Container registry
    └── security/           # Security groups
```

---

## 🔄 3. CI/CD Pipeline (Jenkins)

We implemented a robust **Jenkins** pipeline to automate the software delivery lifecycle.

### **Pipeline Stages**
1. **Checkout:** Pulls the latest code from the Git repository.
2. **Build:** Creates a Docker image containing the PHP application.
3. **Security Scan:** Scans the image for vulnerabilities using Trivy.
4. **Push:** Uploads the secure image to Amazon ECR.
5. **Deploy:** Updates the Kubernetes cluster to use the new image.
6. **Verify:** Checks rollout status to ensure zero-downtime deployment.

### **Key Features**
- **Automated Rollback:** Automatically reverts to the previous stable version if deployment fails.
- **Secret Management:** Uses Kubernetes Secrets and AWS Secrets Manager to protect sensitive data.
- **GitOps:** Deployments are triggered automatically on code changes.

---

## 📊 4. Monitoring & Observability (Grafana & Prometheus)

To ensure system reliability, we implemented a complete monitoring stack using the **kube-prometheus-stack**.

### **Components**
- **Prometheus:** Collects metrics from the EKS cluster, nodes, and pods.
- **Grafana:** Visualizes metrics through interactive dashboards.
- **AlertManager:** Sends notifications when critical thresholds are breached.

### **Dashboards Implemented**
We configured Grafana with pre-built dashboards to monitor:
1. **Cluster Health:** CPU/Memory usage, node status, and pod count.
2. **Application Performance:** Request rates, error rates, and response times.
3. **Database Metrics:** Connection count, query performance, and storage usage.

### **Accessing Monitoring**
- **Grafana URL:** (Port-forwarded locally or via LoadBalancer)
- **Default Credentials:** `admin` / `prom-operator`

---

## 🛡️ 5. Security Best Practices Implemented

- **Private Database:** RDS is placed in private subnets, inaccessible from the public internet.
- **Encrypted Storage:** S3 buckets and EBS volumes are encrypted at rest (AES-256).
- **Least Privilege:** IAM roles and Security Groups restrict access to only what is necessary.
- **Secrets Management:** Database credentials are never hardcoded; they are injected via Kubernetes Secrets.

---

## 🚀 Conclusion

This project demonstrates a modern, industry-standard DevOps approach. By leveraging **AWS**, **Terraform**, **Kubernetes**, and **Jenkins**, we have created an infrastructure that is:
- **Scalable:** Can handle increased traffic automatically.
- **Reliable:** Self-healing capabilities with Kubernetes.
- **Secure:** Built with security-first principles.
- **Maintainable:** Infrastructure as Code makes changes predictable and version-controlled.
