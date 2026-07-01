locals {
  # Préfixe enrichi de l'environnement courant (workspace)
  name_prefix = "${var.project_name}-${terraform.workspace}"

  # Suffixe court basé sur le compte AWS pour éviter les collisions sur les noms de bucket S3
  account_suffix = data.aws_caller_identity.current.account_id

  # Tags communs réutilisés dans les modules (en complément des default_tags du provider)
  common_tags = {
    Project     = var.project_name
    Environment = terraform.workspace
    ManagedBy   = "Terraform"
  }

  # Plages CIDR du VPC et des sous-réseaux
  vpc_cidr             = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
}

data "aws_caller_identity" "current" {}
data "aws_availability_zones" "available" { state = "available" }
