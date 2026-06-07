variable "aws_region" {
  default = "us-east-1"
}

variable "project_name" {
  default = "starttech"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_a" {
  default = "10.0.1.0/24"
}

variable "public_subnet_b" {
  default = "10.0.2.0/24"
}

variable "private_subnet_a" {
  default = "10.0.3.0/24"
}

variable "private_subnet_b" {
  default = "10.0.4.0/24"
}

variable "az_a" {
  default = "us-east-1a"
}

variable "az_b" {
  default = "us-east-1b"
}
