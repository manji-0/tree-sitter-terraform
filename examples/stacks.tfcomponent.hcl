required_providers {
  aws = {
    source  = "hashicorp/aws"
    version = "~> 5.0"
  }
}

variable "aws_region" {
  type = string
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

component "networking" {
  source = "./modules/vpc"
  inputs = {
    cidr   = var.vpc_cidr
    region = var.aws_region
  }
}

output "vpc_id" {
  value = component.networking.vpc_id
}
