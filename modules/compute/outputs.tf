output "ecr_repository_url"   { value = aws_ecr_repository.backend.repository_url }
output "ecr_repository_arn"   { value = aws_ecr_repository.backend.arn }
output "ecs_cluster_name"     { value = aws_ecs_cluster.this.name }
output "ecs_service_name"     { value = aws_ecs_service.backend.name }
output "alb_dns_name"         { value = aws_lb.this.dns_name }
output "alb_arn_suffix"       { value = aws_lb.this.arn_suffix }
output "blue_target_group_arn"  { value = aws_lb_target_group.blue.arn }
output "green_target_group_arn" { value = aws_lb_target_group.green.arn }
