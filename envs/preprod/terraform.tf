terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.50.0"
    }
  }

  backend "s3" {
    bucket         = "praveen-12345678-rrn"
    key            = "envs/gha-perprod/terraform.tfstate"
    region         = "us-west-1"
    encrypt        = true
    dynamodb_table = "Praveen-tfstate-lock"
  }
}
