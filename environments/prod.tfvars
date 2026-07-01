aws_region   = "eu-west-3"
project_name = "taskflow"
alert_email  = "ops@example.com"

# Environnement de production : haute disponibilité et protection activées
container_cpu    = 512
container_memory = 1024
desired_count    = 2
enable_deletion_protection = true
