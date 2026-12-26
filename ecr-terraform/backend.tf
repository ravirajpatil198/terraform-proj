terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0.0"
    }
  }

  backend "s3" {
    bucket = "s3-bucket-1-micro-service"
    key    = "ecr/terraform.tfstate"
    region = "ap-south-1"
  }
}