# VPC

module "vpc" {

  source = "../../modules/vpc"

  vpc_name = var.vpc_name

  vpc_cidr = var.vpc_cidr

  public_subnet_cidrs = var.public_subnet_cidrs

  private_subnet_cidrs = var.private_subnet_cidrs

  availability_zones = var.availability_zones

}



# Security Groups

module "security_group" {

  source = "../../modules/security-group"

  vpc_id = module.vpc.vpc_id

}



# EC2

module "ec2" {

  source = "../../modules/ec2"

  instance_name = "dev-server"

  ami_id = var.ami_id

  instance_type = var.instance_type

  subnet_id = module.vpc.public_subnet_ids[0]

  security_group_id = module.security_group.ec2_sg_id

}



# ECR

module "ecr" {

  source = "../../modules/ecr"

  repository_name = "dev-app"

}



# RDS

module "rds" {

  source = "../../modules/rds"

  db_name = "dev-db"

  username = var.db_username

  password = var.db_password

  subnet_ids = module.vpc.private_subnet_ids

  security_group_id = module.security_group.rds_sg_id

}



# EKS

module "eks" {

  source = "../../modules/eks"

  cluster_name = "dev-eks"

  subnet_ids = module.vpc.private_subnet_ids

  node_instance_type = "t3.small"

  desired_nodes = 2

  min_nodes = 1

  max_nodes = 3

}
