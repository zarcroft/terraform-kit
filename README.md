# TaskFlow — Kit Terraform du projet fil rouge

Ce dépôt contient le code Terraform permettant de provisionner l'intégralité de l'infrastructure AWS du projet fil rouge **TaskFlow**, organisé en six modules réutilisables.

## Structure

```
tf-filrouge/
├── providers.tf          # provider AWS + contrainte de version + backend (à activer)
├── variables.tf          # variables d'entrée avec validation
├── locals.tf             # calculs partagés (préfixes, CIDR, tags)
├── main.tf               # appels aux modules
├── outputs.tf            # valeurs de sortie utiles
├── backend_bootstrap/    # à appliquer UNE SEULE FOIS pour créer le bucket d'état
├── environments/
│   ├── dev.tfvars        # variables de l'environnement dev
│   └── prod.tfvars       # variables de l'environnement prod
├── modules/
│   ├── networking/       # VPC, sous-réseaux, security groups
│   ├── iam/              # rôles ECS + CodeBuild (moindre privilège)
│   ├── storage/          # S3 artefacts + S3 frontend
│   ├── compute/          # ECR, ECS Fargate, ALB, définition de tâche
│   ├── cdn/              # CloudFront + Origin Access Control
│   └── monitoring/       # CloudWatch logs, alarmes, dashboard, SNS
└── .github/workflows/
    └── terraform.yml     # pipeline CI/CD Terraform (scan + plan + apply)
```

## Démarrage rapide

```bash
# 1. Créer le bucket S3 d'état et la table DynamoDB (une seule fois)
cd backend_bootstrap
terraform init && terraform apply -var="account_id=<VOTRE_ACCOUNT_ID>"
cd ..

# 2. Activer le backend dans providers.tf (décommenter le bloc backend "s3")

# 3. Initialiser avec le backend distant
terraform init

# 4. Créer l'espace de travail dev
terraform workspace new dev

# 5. Vérifier le plan avant d'appliquer
terraform plan -var-file="environments/dev.tfvars"

# 6. Appliquer
terraform apply -var-file="environments/dev.tfvars"
```

## Workspaces

| Workspace | Fichier de variables | Usage |
|---|---|---|
| `dev`  | `environments/dev.tfvars`  | Formation / développement |
| `prod` | `environments/prod.tfvars` | Production (2 tâches, protection suppression) |

## Ordre de résolution des dépendances

```
networking → iam → storage → monitoring → compute → cdn
```

Terraform résout ces dépendances automatiquement grâce aux références inter-modules dans `main.tf` — aucun `depends_on` explicite n'est nécessaire.
