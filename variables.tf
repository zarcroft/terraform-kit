variable "aws_region" {
  description = "Région AWS cible"
  type        = string
  default     = "eu-west-3"
}

variable "project_name" {
  description = "Préfixe utilisé pour nommer toutes les ressources"
  type        = string
  default     = "taskflow"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,18}[a-z0-9]$", var.project_name))
    error_message = "project_name doit être en minuscules, entre 3 et 20 caractères, sans espaces."
  }
}

variable "alert_email" {
  description = "Adresse e-mail pour les notifications CloudWatch/SNS"
  type        = string
}

variable "container_image" {
  description = "URI de l'image Docker du backend (ex. 123456789012.dkr.ecr.eu-west-3.amazonaws.com/taskflow-backend:latest)"
  type        = string
  default     = "public.ecr.aws/nginx/nginx:stable-alpine" # image de démarrage remplacée après le premier build CI
}

variable "container_cpu" {
  description = "CPU alloué à la tâche ECS (unités, 256 = 0.25 vCPU)"
  type        = number
  default     = 256
}

variable "container_memory" {
  description = "Mémoire allouée à la tâche ECS (Mo)"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Nombre de tâches ECS en service"
  type        = number
  default     = 1
}

variable "enable_deletion_protection" {
  description = "Protéger les ressources sensibles contre la suppression accidentelle (true en prod)"
  type        = bool
  default     = false
}
