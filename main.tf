# ─────────────────────────────────────────────────────────────────────
# ÉTAPE 3 — Réseau
# ─────────────────────────────────────────────────────────────────────
module "networking" {
  source = "./modules/networking"

  name_prefix          = local.name_prefix
  vpc_cidr             = local.vpc_cidr
  public_subnet_cidrs  = local.public_subnet_cidrs
  private_subnet_cidrs = local.private_subnet_cidrs
  availability_zones   = slice(data.aws_availability_zones.available.names, 0, 2)
}

# ─────────────────────────────────────────────────────────────────────
# ÉTAPE 4 — IAM (moindre privilège)
# ─────────────────────────────────────────────────────────────────────
module "iam" {
  source = "./modules/iam"

  name_prefix        = local.name_prefix
  aws_region         = var.aws_region
  account_id         = local.account_suffix
  artifacts_bucket   = module.storage.artifacts_bucket_name
  ecr_repository_arn = module.compute.ecr_repository_arn
}

# ─────────────────────────────────────────────────────────────────────
# ÉTAPE 5 — Stockage S3
# ─────────────────────────────────────────────────────────────────────
module "storage" {
  source = "./modules/storage"

  name_prefix    = local.name_prefix
  account_suffix = local.account_suffix
}

# ─────────────────────────────────────────────────────────────────────
# ÉTAPE 6 — Compute (ECR + ECS + ALB)
# ─────────────────────────────────────────────────────────────────────
module "compute" {
  source = "./modules/compute"

  name_prefix              = local.name_prefix
  aws_region               = var.aws_region
  vpc_id                   = module.networking.vpc_id
  public_subnet_ids        = module.networking.public_subnet_ids
  private_subnet_ids       = module.networking.private_subnet_ids
  alb_security_group_id    = module.networking.alb_sg_id
  ecs_security_group_id    = module.networking.ecs_sg_id
  ecs_execution_role_arn   = module.iam.ecs_execution_role_arn
  ecs_task_role_arn        = module.iam.ecs_task_role_arn
  container_image          = var.container_image
  container_cpu            = var.container_cpu
  container_memory         = var.container_memory
  desired_count            = var.desired_count
  log_group_name           = module.monitoring.ecs_log_group_name
  enable_deletion_protection = var.enable_deletion_protection
}

# ─────────────────────────────────────────────────────────────────────
# ÉTAPE 7 — CDN (CloudFront + OAC)
# ─────────────────────────────────────────────────────────────────────
module "cdn" {
  source = "./modules/cdn"

  name_prefix           = local.name_prefix
  frontend_bucket_name  = module.storage.frontend_bucket_name
  frontend_bucket_domain = module.storage.frontend_bucket_regional_domain
}

# ─────────────────────────────────────────────────────────────────────
# ÉTAPE 8 — Monitoring (CloudWatch + SNS)
# ─────────────────────────────────────────────────────────────────────
module "monitoring" {
  source = "./modules/monitoring"

  name_prefix        = local.name_prefix
  alert_email        = var.alert_email
  ecs_cluster_name   = module.compute.ecs_cluster_name
  ecs_service_name   = module.compute.ecs_service_name
  alb_arn_suffix     = module.compute.alb_arn_suffix
}
