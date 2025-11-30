# 🚀 MyShop DevOps - Complete Setup Guide

Welcome! This guide will help you deploy your MyShop application to AWS with full DevOps automation.

## 📚 Documentation Index

Follow these guides in order:

### 1. **AWS Setup** → [`docs/00-aws-setup-guide.md`](docs/00-aws-setup-guide.md)
- Create AWS account
- Install required tools (AWS CLI, Terraform, kubectl, Helm)
- Configure AWS credentials
- Set up billing alerts

**Time:** ~30 minutes

---

### 2. **Terraform Infrastructure** → [`docs/01-terraform-guide.md`](docs/01-terraform-guide.md)
- Deploy VPC, EKS, RDS, S3, ECR to AWS
- Step-by-step Terraform commands
- Understanding what gets created
- Cost optimization tips

**Time:** ~20 minutes (plus 15-20 min deployment time)

---

### 3. **Monitoring Setup** → [`docs/02-monitoring-guide.md`](docs/02-monitoring-guide.md)
- Install Prometheus + Grafana
- Access dashboards
- Set up alerts
- Understanding metrics

**Time:** ~15 minutes

---

## 🎯 Quick Start (For Experienced Users)

If you're familiar with AWS and Terraform:

```bash
# 1. Configure AWS
aws configure

# 2. Edit Terraform variables
cd terraform/environments/dev
nano terraform.tfvars  # Change alert_email and other values

# 3. Deploy infrastructure
terraform init
terraform plan
terraform apply

# 4. Configure kubectl
aws eks update-kubeconfig --name $(terraform output -raw eks_cluster_name) --region us-east-1

# 5. Deploy monitoring
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install monitoring prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace

# 6. Access Grafana
kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
# Open http://localhost:3000 (admin/prom-operator)
```

---

## 📁 Project Structure

```
myshop/
├── terraform/                    # Infrastructure as Code
│   ├── environments/dev/         # Development environment config
│   └── modules/                  # Reusable Terraform modules
│       ├── vpc/                  # Network setup
│       ├── eks/                  # Kubernetes cluster
│       ├── rds/                  # MySQL database
│       ├── s3/                   # File storage
│       ├── ecr/                  # Container registry
│       └── security/             # Security groups & IAM
├── k8s/                          # Kubernetes manifests
│   ├── namespace.yaml
│   ├── secrets.yaml
│   ├── web-deployment.yaml
│   ├── mysql-deployment.yaml
│   └── services.yaml
├── monitoring/                   # Monitoring configuration
│   ├── values/                   # Helm values
│   ├── dashboards/               # Grafana dashboards
│   └── alerts/                   # Alert rules
├── docs/                         # Documentation
│   ├── 00-aws-setup-guide.md
│   ├── 01-terraform-guide.md
│   └── 02-monitoring-guide.md
├── Dockerfile                    # Container image definition
├── docker-compose.yml            # Local development
└── jenkinsfile                   # CI/CD pipeline
```

---

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                         AWS Cloud                            │
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                    VPC (10.0.0.0/16)                   │ │
│  │                                                        │ │
│  │  ┌──────────────┐         ┌──────────────────────┐   │ │
│  │  │ Public       │         │ Private Subnets      │   │ │
│  │  │ Subnets      │         │                      │   │ │
│  │  │              │         │  ┌────────────────┐  │   │ │
│  │  │ - ALB        │────────▶│  │ EKS Cluster    │  │   │ │
│  │  │ - NAT GW     │         │  │ - Web Pods (2) │  │   │ │
│  │  └──────────────┘         │  │ - Monitoring   │  │   │ │
│  │                           │  └────────────────┘  │   │ │
│  │                           │                      │   │ │
│  │                           │  ┌────────────────┐  │   │ │
│  │                           │  │ RDS MySQL      │  │   │ │
│  │                           │  └────────────────┘  │   │ │
│  │                           └──────────────────────┘   │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐                  │
│  │ S3       │  │ ECR      │  │ Secrets  │                  │
│  │ Buckets  │  │ Registry │  │ Manager  │                  │
│  └──────────┘  └──────────┘  └──────────┘                  │
└─────────────────────────────────────────────────────────────┘
```

---

## 💰 Cost Estimate

### Development Environment (~$252/month)

| Service | Monthly Cost |
|---------|--------------|
| EKS Cluster | $73 |
| EC2 (2x t3.medium) | $60 |
| RDS (db.t3.small) | $50 |
| Load Balancer | $23 |
| NAT Gateway | $32 |
| S3 + ECR + Logs | $5 |
| **Total** | **~$252** |

> [!TIP]
> **Save money:** Run `terraform destroy` when not using the infrastructure!

---

## ✅ What You Get

After completing all guides, you'll have:

- ✅ **Automated Infrastructure** - Everything defined in code
- ✅ **Kubernetes Cluster** - Running on AWS EKS
- ✅ **Managed Database** - RDS MySQL with backups
- ✅ **Secure Storage** - S3 buckets for images/logs
- ✅ **Container Registry** - ECR for Docker images
- ✅ **Monitoring** - Prometheus + Grafana dashboards
- ✅ **CI/CD Pipeline** - Jenkins automation
- ✅ **Production-Ready** - Security, scaling, backups

---

## 🆘 Getting Help

### Common Issues

**"AWS credentials not found"**
```bash
aws configure
# Enter your Access Key ID and Secret Access Key
```

**"Terraform command not found"**
```bash
# Re-install Terraform (see docs/00-aws-setup-guide.md)
```

**"kubectl: connection refused"**
```bash
# Reconfigure kubectl
aws eks update-kubeconfig --name myshop-dev-eks --region us-east-1
```

**"Grafana won't load"**
```bash
# Check if pod is running
kubectl get pods -n monitoring | grep grafana
```

### Resources

- **AWS Documentation:** https://docs.aws.amazon.com
- **Terraform Registry:** https://registry.terraform.io/providers/hashicorp/aws
- **Kubernetes Docs:** https://kubernetes.io/docs
- **Grafana Docs:** https://grafana.com/docs

---

## 🔐 Security Checklist

Before going to production:

- [ ] Change default passwords in `terraform.tfvars`
- [ ] Enable MFA on AWS account
- [ ] Set up billing alerts
- [ ] Review security groups
- [ ] Enable RDS encryption
- [ ] Set up backup retention
- [ ] Configure SSL/TLS certificates
- [ ] Implement network policies
- [ ] Set up CloudTrail logging
- [ ] Review IAM permissions

---

## 🚀 Next Steps After Setup

1. **Deploy Your Application**
   - Build Docker image
   - Push to ECR
   - Update K8s manifests
   - Deploy to EKS

2. **Configure CI/CD**
   - Set up Jenkins
   - Configure webhooks
   - Automate deployments

3. **Production Hardening**
   - Enable Multi-AZ
   - Set up auto-scaling
   - Configure backups
   - Implement disaster recovery

---

## 📞 Support

Need help? Have questions?

1. Check the troubleshooting sections in each guide
2. Review AWS CloudWatch logs
3. Check Kubernetes pod logs: `kubectl logs <pod-name> -n myshop`
4. Ask me for clarification on any step!

---

**Ready to get started?** Begin with [`docs/00-aws-setup-guide.md`](docs/00-aws-setup-guide.md)! 🎉
