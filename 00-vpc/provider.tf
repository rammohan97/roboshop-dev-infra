terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.10.0"
        }
    }

    backend "s3" {
        bucket = "terra-remote-state-dev"
        key = "roboshop-dev-vpc"
        region = "us-east-1"
        encrypt = true
    }
}

provider "aws" {
  region = "us-east-1"
}