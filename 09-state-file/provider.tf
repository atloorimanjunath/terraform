terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }

  backend "s3" {
    bucket       = "manju-dev-state-file"
    key          = "remote-demo.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # Native S3 state locking (Terraform v1.10+)
  }

}

provider "aws" {
  region = "us-east-1"
}