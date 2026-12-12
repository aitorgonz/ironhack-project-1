terraform {

  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "aitor-ironhack-tfstate-bucket" # same name as in bootstrap
    key            = "project1/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "ironhack-tf-lock"
    encrypt        = true
  }
}

provider "aws" {
  region = "eu-central-1"
}
