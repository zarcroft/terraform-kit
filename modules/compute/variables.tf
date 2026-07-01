variable "name_prefix"              { type = string }
variable "aws_region"               { type = string }
variable "vpc_id"                   { type = string }
variable "public_subnet_ids"        { type = list(string) }
variable "private_subnet_ids"       { type = list(string) }
variable "alb_security_group_id"    { type = string }
variable "ecs_security_group_id"    { type = string }
variable "ecs_execution_role_arn"   { type = string }
variable "ecs_task_role_arn"        { type = string }
variable "container_image"          { type = string }
variable "container_cpu"            { type = number }
variable "container_memory"         { type = number }
variable "desired_count"            { type = number }
variable "log_group_name"           { type = string }
variable "enable_deletion_protection" {
  type    = bool
  default = false
}
