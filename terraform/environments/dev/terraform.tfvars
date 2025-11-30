# Project Configuration
project_name = "myshop"
environment  = "dev"
aws_region   = "eu-central-1"

# VPC Configuration
vpc_cidr = "10.0.0.0/16"

# EKS Configuration
eks_cluster_version    = "1.28"
eks_node_instance_type = "t3.medium"
eks_desired_nodes      = 2
eks_min_nodes          = 1
eks_max_nodes          = 4

# RDS Configuration
db_name            = "myshop"
db_username        = "admin"
db_instance_class  = "db.t3.small"
db_allocated_storage = 20
db_multi_az        = false  # Set to true for production

# S3 Configuration
enable_versioning = true

# Tags
tags = {
  Project     = "MyShop"
  Environment = "Development"
  ManagedBy   = "Terraform"
}

# Alert Email (CHANGE THIS!)
alert_email = "momenawab@gmail.com"
