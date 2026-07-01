# ─────────────────────────────────────────────────────────────────────
# Bootstrap : créer le backend Terraform distant (état S3 + verrou DynamoDB)
# À appliquer UNE SEULE FOIS, depuis l'état local (avant de migrer le backend).
# ─────────────────────────────────────────────────────────────────────
terraform {
  required_version = ">= 1.7"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" { region = var.aws_region }

variable "aws_region"    { default = "eu-west-3" }
variable "project_name"  { default = "taskflow" }
variable "account_id"    { description = "Votre AWS Account ID (12 chiffres)" }

resource "aws_s3_bucket" "tfstate" {
  bucket = "${var.project_name}-tf-state-${var.account_id}"

  lifecycle { prevent_destroy = true }
}

resource "aws_s3_bucket_versioning" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id
  versioning_configuration { status = "Enabled" }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id
  rule {
    apply_server_side_encryption_by_default { sse_algorithm = "AES256" }
  }
}

resource "aws_s3_bucket_public_access_block" "tfstate" {
  bucket                  = aws_s3_bucket.tfstate.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_dynamodb_table" "tflock" {
  name         = "${var.project_name}-tf-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

output "state_bucket_name" { value = aws_s3_bucket.tfstate.bucket }
output "lock_table_name"   { value = aws_dynamodb_table.tflock.name }
