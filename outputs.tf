output "vpc_id" {
  description = "ID du VPC provisionné"
  value       = module.networking.vpc_id
}

output "alb_dns_name" {
  description = "DNS de l'Application Load Balancer (backend API)"
  value       = module.compute.alb_dns_name
}

output "cloudfront_domain" {
  description = "URL publique CloudFront du frontend"
  value       = "https://${module.cdn.cloudfront_domain_name}"
}

output "ecr_repository_url" {
  description = "URL du registre ECR pour l'image backend"
  value       = module.compute.ecr_repository_url
}

output "artifacts_bucket_name" {
  description = "Nom du bucket S3 des artefacts de build"
  value       = module.storage.artifacts_bucket_name
}

output "frontend_bucket_name" {
  description = "Nom du bucket S3 du frontend statique"
  value       = module.storage.frontend_bucket_name
}

output "ecs_cluster_name" {
  value = module.compute.ecs_cluster_name
}

output "sns_alerts_topic_arn" {
  description = "ARN de la rubrique SNS d'alertes"
  value       = module.monitoring.sns_topic_arn
}
