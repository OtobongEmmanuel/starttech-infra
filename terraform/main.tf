terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "networking" {
  source = "./modules/networking"

  project_name     = var.project_name
  vpc_cidr         = var.vpc_cidr
  public_subnet_a  = var.public_subnet_a
  public_subnet_b  = var.public_subnet_b
  private_subnet_a = var.private_subnet_a
  private_subnet_b = var.private_subnet_b
  az_a             = var.az_a
  az_b             = var.az_b
}

module "storage" {
  source = "./modules/storage"

  project_name            = var.project_name
  private_subnet_ids      = module.networking.private_subnet_ids
  redis_security_group_id = module.networking.redis_security_group_id
  bucket_name             = "${var.project_name}-frontend-${random_id.bucket_suffix.hex}"
}

module "compute" {
  source = "./modules/compute"

  project_name = var.project_name

  vpc_id = module.networking.vpc_id

  public_subnet_ids = module.networking.public_subnet_ids

  private_subnet_ids = module.networking.private_subnet_ids

  alb_security_group_id = module.networking.alb_security_group_id

  backend_security_group_id = module.networking.backend_security_group_id
}

module "monitoring" {
  source = "./modules/monitoring"

  project_name = var.project_name
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_ecr_repository" "backend" {

  name = "${var.project_name}-backend"

  image_scanning_configuration {
    scan_on_push = true
  }

  force_delete = true
}
