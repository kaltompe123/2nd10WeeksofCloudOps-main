terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = ">= 5.25.0"
    }
  }

  backend "s3" {
    bucket = "new-terraform-state-bucket-2026-12"
    key    = "ec2/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true 
  }

  required_version = ">= 1.10"
}
provider "aws" {
  region = "us-east-1"
}
