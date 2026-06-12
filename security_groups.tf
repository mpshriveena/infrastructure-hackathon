# Security Groups

# RDS Security Group
resource "aws_security_group" "rds_sg" {
  name        = "my-app-rds-sg"
  description = "Security group for RDS databases"
  vpc_id      = data.aws_vpc.main.id
  
  ingress {
    description = "PostgreSQL from application servers"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  tags = {
    Name        = "my-app-rds-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Application Security Group
resource "aws_security_group" "app_sg" {
  name        = "my-app-application-sg"
  description = "Security group for application servers"
  vpc_id      = data.aws_vpc.main.id
  
  ingress {
    description = "HTTPS from load balancer"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
  
  ingress {
    description = "HTTP from load balancer"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  tags = {
    Name        = "my-app-application-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Data source for existing VPC (not managed by Terraform)
data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["main-vpc"]
  }
}