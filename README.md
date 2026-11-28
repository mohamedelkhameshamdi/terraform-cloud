<<<<<<< HEAD
# terraform-CI-CD

Modular, secure AWS platform deployed with Terraform and validated by a GitHub Actions pipeline.
VPC (2 AZ) -> ALB -> Auto Scaling Group (private subnets) -> RDS MySQL (private), S3 bucket, remote S3 state.
See [docs/architecture.md](docs/architecture.md).

## Prerequisites
- Terraform >= 1.10 (tested with 1.17.2), AWS CLI v2, Git
- An AWS account with a budget alert, and an IAM / SSO identity for yourself

## Authentication (no secret in clear text)
```powershell
aws configure sso        # or: aws configure   (keys stay in %USERPROFILE%\.aws, never in the repo)
aws sts get-caller-identity
```
CI uses GitHub OIDC: create an IAM role trusted by `repo:mohamedelkhameshamdi/terraform-CI-CD`, store its ARN in the
repository secret `AWS_ROLE_ARN` and the state bucket name in the repository variable `TF_STATE_BUCKET`.

## 1. Bootstrap the remote state (once)
```powershell
cd bootstrap
terraform init
terraform apply -var="state_bucket_name=<unique-bucket-name>"
```

## 2. Deploy an environment
```powershell
cd environments\dev
terraform init -backend-config="bucket=<unique-bucket-name>"
terraform fmt -recursive ..\..
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output app_url
```

## 3. Destroy (always after the demo)
```powershell
terraform destroy
```

## Modules
`network`, `security`, `load-balancer`, `compute`, `database`, `storage` - each has its own README in `modules/<name>/`.

## Main variables / outputs
Variables: `aws_region`, `environment`, `vpc_cidr`, `instance_type`, `min_size`, `max_size`, `db_instance_class`, `project_name`
(see `environments/*/terraform.tfvars.example`). Outputs: `app_url`, `vpc_id`, `asg_name`, `db_endpoint`, `db_master_secret_arn`, `assets_bucket`.

## CI/CD
- Pull request: fmt -check, init, validate, plan (dev/test/prod), plan published in the job summary and as an artifact.
- Apply: only from `main`; automatic for `dev`, manual dispatch for `test`/`prod`, gated by GitHub Environment reviewers.

## Costs and known limits
NAT Gateway, ALB, EC2, RDS and public IPv4 addresses are billed hourly. One NAT Gateway (single AZ) is used to limit cost.
Run `terraform destroy` as soon as the demo is finished.

## Troubleshooting
- `Error acquiring the state lock`: another run is active; wait, or `terraform force-unlock <id>` if it crashed.
- Target group stays unhealthy: check that the app SG allows port 80 from the ALB SG and that the instance has outbound access (NAT) to install nginx.
- `use_lockfile` unsupported: upgrade Terraform to >= 1.10.
=======
# terraform-cloud
conception and automated deployment of a Cloud platform
>>>>>>> add7a5cd8c915da0f3821d39a658a638d406e6db
