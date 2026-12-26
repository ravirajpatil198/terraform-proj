terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0.0"
    }
  }

  backend "s3" {
    bucket = "s3-bucket-1-micro-service"
    key    = "ec2/terraform.tfstate"
    region = "ap-south-1"
  }

}
provider "aws" {
  region = "ap-south-1"
  profile = "terraform"
}
