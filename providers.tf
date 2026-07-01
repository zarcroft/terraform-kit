terraform {
  required_version = ">= 1.7"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }

  # ÉTAPE 2 — décommenter et adapter après avoir créé le bucket et la table DynamoDB
backend "s3" {
  bucket         = "taskflow-tf-state-096968135927-flo"
  key            = "taskflow/terraform.tfstate"
  region         = "eu-west-3"
  dynamodb_table = "taskflow-tf-locks"
  encrypt        = true
}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = terraform.workspace
      ManagedBy   = "Terraform"
    }
  }
}
