# RDS Database Instances

# Production PostgreSQL database
resource "aws_db_instance" "app_postgres_prod" {
  identifier           = "my-app-postgres-prod"
  engine               = "postgres"
  engine_version       = "15.4"
  instance_class       = "db.t3.medium"
  allocated_storage    = 100
  storage_type         = "gp3"
  storage_encrypted    = true
  
  db_name  = "appdb"
  username = "dbadmin"
  
  # Password should be in AWS Secrets Manager
  manage_master_user_password = true
  
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  
  backup_retention_period = 7
  backup_window          = "03:00-04:00"
  maintenance_window     = "sun:04:00-sun:05:00"
  
  multi_az               = true
  skip_final_snapshot    = false
  final_snapshot_identifier = "my-app-postgres-prod-final"
  
  tags = {
    Name        = "my-app-postgres-prod"
    Environment = "prod"
    ManagedBy   = "Terraform"
    Owner       = "data-team@company.com"
  }
}

# Staging database
resource "aws_db_instance" "app_postgres_staging" {
  identifier           = "my-app-postgres-staging"
  engine               = "postgres"
  engine_version       = "15.4"
  instance_class       = "db.t3.small"
  allocated_storage    = 20
  storage_type         = "gp3"
  
  db_name  = "appdb_staging"
  username = "dbadmin"
  
  manage_master_user_password = true
  
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  
  backup_retention_period = 3
  multi_az               = false
  skip_final_snapshot    = true
  
  tags = {
    Name        = "my-app-postgres-staging"
    Environment = "staging"
    ManagedBy   = "Terraform"
    Owner       = "data-team@company.com"
  }
}