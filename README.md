# MyShop - Complete DevOps Infrastructure

> **Complete AWS deployment with Terraform, Kubernetes, and Monitoring**

---

## 🚀 Quick Start

**New to AWS/Terraform/Kubernetes?** Start here:

1. **[Installation Guide](docs/INSTALLATION.md)** - Complete step-by-step setup (2-3 hours)

**Already familiar?** Follow the quick path:

```bash
# 1. Setup AWS
aws configure

# 2. Deploy infrastructure
cd terraform/environments/dev
nano terraform.tfvars  # Edit your email and settings
terraform init
terraform apply

# 3. Configure kubectl
aws eks update-kubeconfig --name $(terraform output -raw eks_cluster_name) --region us-east-1

# 4. Deploy monitoring
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install monitoring prometheus-community/kube-prometheus-stack -n monitoring --create-namespace

# 5. Deploy application
kubectl apply -f k8s/
```

---

## 📚 Project Documentation & Deliverables

This project includes comprehensive documentation covering design, implementation, and tutorials.

### 📄 Presentation
- **[MyShop DevOps Presentation (PPTX)](MyShop_Presentation.pptx)** - Detailed project overview, architecture diagrams, and technical deep dive.

### 📘 Guides & Tutorials
1. **[AWS Setup Guide](docs/00-aws-setup-guide.md)** - Create AWS account, install tools, configure credentials
2. **[Terraform Guide](docs/01-terraform-guide.md)** - Deploy infrastructure to AWS
3. **[Monitoring Guide](docs/02-monitoring-guide.md)** - Set up Grafana & Prometheus
4. **[Jenkins Guide](docs/03-jenkins-guide.md)** - Configure CI/CD pipeline

### 🛠️ Technical Reports
- **[DevOps Overview](DEVOPS_OVERVIEW.md)** - High-level architecture and implementation details.
- **[Installation Guide](docs/INSTALLATION.md)** - Complete step-by-step setup (2-3 hours)

---

### Beginner Guides (Step-by-Step)

1. **[AWS Setup Guide](docs/00-aws-setup-guide.md)** - Create AWS account, install tools, configure credentials
2. **[Terraform Guide](docs/01-terraform-guide.md)** - Deploy infrastructure to AWS
3. **[Monitoring Guide](docs/02-monitoring-guide.md)** - Set up Grafana & Prometheus
4. **[Jenkins Guide](docs/03-jenkins-guide.md)** - Configure CI/CD pipeline

### Complete Installation

- **[INSTALLATION.md](docs/INSTALLATION.md)** - Master guide covering everything from zero to deployed

### Reference Documentation

- **[terraform/README.md](terraform/README.md)** - Infrastructure overview and quick reference

---

## 🏗️ What's Included

### Infrastructure (Terraform)

- ✅ **VPC** - Isolated network with public/private subnets
- ✅ **EKS** - Managed Kubernetes cluster (2-4 nodes)
- ✅ **RDS** - MySQL 8.0 database with automated backups
- ✅ **S3** - Buckets for images and logs
- ✅ **ECR** - Private Docker registry
- ✅ **Security** - Security groups, IAM roles, encryption

### Monitoring

- ✅ **Prometheus** - Metrics collection
- ✅ **Grafana** - Visualization dashboards
- ✅ **AlertManager** - Alert notifications
- ✅ **Exporters** - Node, MySQL, and application metrics

### CI/CD

- ✅ **Jenkins Pipeline** - Automated build and deployment
- ✅ **Security Scanning** - Trivy vulnerability scanning
- ✅ **Automated Rollback** - Automatic rollback on failure
- ✅ **ECR Integration** - Push images to AWS ECR
- ✅ **EKS Deployment** - Deploy to Kubernetes cluster

---

## 💰 Cost

**Development Environment:** ~$252/month

| Service | Cost |
|---------|------|
| EKS Cluster | $73 |
| EC2 (2x t3.medium) | $60 |
| RDS (db.t3.small) | $50 |
| Load Balancer | $23 |
| NAT Gateway | $32 |
| Other (S3, ECR, logs) | $14 |

> **💡 Tip:** Run `terraform destroy` when not in use to save money!

---

## 📁 Project Structure

```
myshop/
├── docs/                          # 📚 Documentation
│   ├── INSTALLATION.md            # Complete installation guide
│   ├── 00-aws-setup-guide.md      # AWS account & tools
│   ├── 01-terraform-guide.md      # Infrastructure deployment
│   ├── 02-monitoring-guide.md     # Grafana & Prometheus
│   └── 03-jenkins-guide.md        # CI/CD setup
│
├── terraform/                     # 🏗️ Infrastructure as Code
│   ├── README.md                  # Infrastructure overview
│   ├── environments/dev/          # Development environment
│   │   └── terraform.tfvars       # ✏️ EDIT THIS!
│   └── modules/                   # Reusable modules
│       ├── vpc/                   # Network
│       ├── eks/                   # Kubernetes
│       ├── rds/                   # Database
│       ├── s3/                    # Storage
│       ├── ecr/                   # Container registry
│       └── security/              # Security groups
│
├── k8s/                           # ☸️ Kubernetes manifests
├── Dockerfile                     # 🐳 Container image
├── docker-compose.yml             # Local development
└── jenkinsfile                    # 🔄 CI/CD pipeline
```

---

## 🎯 Architecture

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

## ✅ Features

### Infrastructure
- 🔒 **Secure** - Private subnets, security groups, encryption
- 📈 **Scalable** - Auto-scaling node groups (1-4 nodes)
- 💾 **Reliable** - RDS with automated backups
- 🌍 **Multi-AZ** - High availability (optional)

### Monitoring
- 📊 **Dashboards** - Pre-configured Grafana dashboards
- 🚨 **Alerts** - Email/Slack notifications
- 📈 **Metrics** - CPU, memory, network, application
- 🔍 **Logging** - CloudWatch integration

### CI/CD
- 🔄 **Automated** - Build on git push
- 🔒 **Secure** - Vulnerability scanning
- 🚀 **Fast** - Optimized Docker builds
- ↩️ **Safe** - Automatic rollback on failure

---

## 🚀 Getting Started

### Prerequisites

- Linux machine (Ubuntu/Debian)
- AWS account with billing enabled
- 2-3 hours for complete setup
- ~$252/month budget

### Installation Steps

**Follow the [Installation Guide](docs/INSTALLATION.md)** for complete step-by-step instructions.

**Summary:**
1. Install tools (AWS CLI, Terraform, kubectl, Helm)
2. Configure AWS credentials
3. Deploy infrastructure with Terraform
4. Deploy application to Kubernetes
5. Set up monitoring
6. Configure Jenkins CI/CD

---

## 🆘 Troubleshooting

### Common Issues

**"AWS credentials not found"**
```bash
aws configure
```

**"Terraform command not found"**
```bash
# See docs/00-aws-setup-guide.md for installation
```

**"kubectl: connection refused"**
```bash
aws eks update-kubeconfig --name myshop-dev-eks --region us-east-1
```

**"Pods stuck in Pending"**
```bash
kubectl describe pod <pod-name> -n myshop
```

### Get Help

- Check the troubleshooting sections in each guide
- Review AWS CloudWatch logs
- Check Kubernetes pod logs: `kubectl logs <pod-name> -n myshop`

---

## 🔐 Security

### Implemented

- ✅ Private subnets for EKS and RDS
- ✅ Security groups with least privilege
- ✅ Encryption at rest (RDS, S3, EBS)
- ✅ Secrets in AWS Secrets Manager
- ✅ Container image scanning
- ✅ IAM roles with minimal permissions

### Before Production

- [ ] Enable MFA on AWS account
- [ ] Set up VPN or bastion host
- [ ] Configure network policies
- [ ] Enable CloudTrail logging
- [ ] Set up WAF (Web Application Firewall)
- [ ] Implement backup and disaster recovery

---

## 📊 Monitoring

### Access Grafana

```bash
kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
```

Open http://localhost:3000
- Username: `admin`
- Password: `admin123`

### Pre-configured Dashboards

- Kubernetes Cluster Overview
- Node Metrics
- Pod Metrics
- Application Performance
- MySQL Database Metrics

---

## 🔄 CI/CD Pipeline

### Automated Stages

1. **Checkout** - Pull latest code
2. **Security Scan** - Trivy vulnerability scanning
3. **Build** - Docker image build
4. **Push** - Push to ECR
5. **Deploy** - Deploy to EKS
6. **Verify** - Health checks
7. **Cleanup** - Remove old images

### Trigger Build

**Manually:**
- Jenkins UI → Build Now

**Automatically:**
- Git push to main branch (webhook required)

---

## 📝 Customization

### Change AWS Region

Edit `terraform/environments/dev/terraform.tfvars`:
```hcl
aws_region = "us-west-2"
```

### Change Instance Sizes

Edit `terraform/environments/dev/terraform.tfvars`:
```hcl
eks_node_instance_type = "t3.small"  # Smaller/cheaper
rds_instance_class     = "db.t3.micro"
```

### Add More Nodes

Edit `terraform/environments/dev/terraform.tfvars`:
```hcl
eks_desired_nodes = 3
eks_max_nodes     = 6
```

---

## 🧹 Cleanup

**To destroy all infrastructure:**

```bash
# Delete Kubernetes resources
kubectl delete namespace myshop
kubectl delete namespace monitoring

# Destroy AWS infrastructure
cd terraform/environments/dev
terraform destroy
```

Type `yes` to confirm. This takes 10-15 minutes.

---

## 📚 Learning Resources

- **AWS:** https://docs.aws.amazon.com
- **Terraform:** https://registry.terraform.io/providers/hashicorp/aws
- **Kubernetes:** https://kubernetes.io/docs
- **Grafana:** https://grafana.com/docs
- **Prometheus:** https://prometheus.io/docs

---

## 🎉 Success!

You now have a production-ready DevOps infrastructure with:
- ✅ Automated infrastructure provisioning
- ✅ Kubernetes orchestration
- ✅ Managed database
- ✅ Comprehensive monitoring
- ✅ CI/CD automation

**Questions?** Check the documentation or ask for help! 😊
