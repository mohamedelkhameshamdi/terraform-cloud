# Projet Terraform 5 | Infrastructure Cloud avec CI/CD

Deploy a modular AWS web application using Terraform: a two-AZ VPC, public Application
Load Balancer, private Auto Scaling application tier, private MySQL RDS database, and a
private S3 assets bucket. GitHub Actions validates and plans all environments and gates
applies through GitHub Environments.

See [docs/architecture.md](docs/architecture.md) for the network and security diagram.

## Architecture

- VPC `10.20.0.0/16` over two Availability Zones, with two public, two private app, and
  two isolated private DB subnets.
- Internet Gateway and one NAT Gateway with an EIP; S3 gateway endpoint for app subnets.
- Public ALB (HTTP 80; optional HTTPS 443) forwards to an ASG in private app subnets.
- ASG uses Amazon Linux 2023, IMDSv2, encrypted gp3 disks, ELB health checks, and CPU
  target tracking (2-4 instances in dev/test).
- Encrypted, non-public MySQL 8.0 RDS in its own DB subnet group.
- Manually created S3 assets and remote-state buckets. Terraform manages selected
  assets-bucket configuration but never manages `aws_s3_bucket`.

## Prerequisites

- AWS Academy Learner Lab with the `voclabs` role active and temporary credentials
  available to the AWS CLI through environment variables or the configured AWS profile.
- Terraform >= 1.10 (tested locally with 1.16.4; CI uses 1.17.2), AWS CLI v2, and Git.
- The existing state bucket `cloud5-tfstate-hamdi-2026`; an assets bucket for each
  environment, named `cloud5-<env>-<account_id>-assets`.
- A GitHub repository configured with the temporary AWS credential secrets described
  under [CI/CD](#cicd).

## Authentication (no secrets in the repository)

Start the Learner Lab and activate its `voclabs` role. Supply its temporary credentials
through your local environment or configured AWS profile; they expire and must be
refreshed from the lab. Confirm the active account and role:

```powershell
aws sts get-caller-identity
```

Never put access keys, session tokens, or the database password in tracked files or
Terraform variable files. Set the DB password in the current PowerShell session with
`$env:TF_VAR_db_password = "<choose-a-password>"`.

## Initialize, plan, apply, and destroy

Run commands from the environment directory. The state bucket is pre-created and the
backend bucket is passed at initialization; each environment uses its own state key.
Create any missing assets bucket(s) first, using the account ID returned by STS:

```powershell
$accountId = (aws sts get-caller-identity --query Account --output text)
aws s3api create-bucket --bucket "cloud5-dev-$accountId-assets" --region us-east-1
aws s3api create-bucket --bucket "cloud5-test-$accountId-assets" --region us-east-1
aws s3api create-bucket --bucket "cloud5-prod-$accountId-assets" --region us-east-1
```

Do not run `create-bucket` again for a bucket that already exists. The storage module
sets versioning, AES256 encryption, public access blocking, lifecycle rules, and a
TLS-only bucket policy after provisioning.

Example for dev; use `environments\test` or `environments\prod` for the other state keys:

```powershell
cd environments\dev
terraform fmt -recursive ..\..
terraform init -backend-config="bucket=cloud5-tfstate-hamdi-2026"
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output app_url
```

After testing, destroy resources when appropriate:

```powershell
terraform destroy
```

Prod has RDS deletion protection enabled and keeps a final snapshot. Before destroying
prod, deliberately disable deletion protection in its configuration, apply that change,
then run `terraform destroy`; preserve or remove the final snapshot according to your
retention needs. Terraform does not delete the manually created S3 buckets.

## Modules

| Module | Responsibility |
|---|---|
| `network` | VPC, subnets, IGW, NAT, route tables, S3 gateway endpoint |
| `security` | ALB/app/DB security groups and optional IAM profile |
| `load-balancer` | Public ALB, target group, HTTP and optional HTTPS listeners |
| `compute` | Launch Template, ASG, health checks, CPU target tracking |
| `database` | Encrypted private MySQL RDS and dedicated DB subnet group |
| `storage` | Security and lifecycle configuration for manually created S3 assets bucket |

Each module has `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`, and a module README.

## Variables and outputs

Environment variables are declared in `environments/<env>/variables.tf`. Common inputs
include `aws_region` (fixed to `us-east-1`), `vpc_cidr`, `instance_type`, `min_size`,
`max_size`, `db_instance_class`, `db_multi_az`, and
`existing_instance_profile_name` (default `LabInstanceProfile`). `db_password` is
required, sensitive, has no default, and is supplied using `TF_VAR_db_password`.
`terraform.tfvars.example` contains only non-secret examples.

Important outputs: `app_url`, `vpc_id`, `asg_name`, `db_endpoint`, and `assets_bucket`.
The DB endpoint is private; the password is not an output.

## CI/CD

Pull requests run fmt, init, validate, and plan for dev/test/prod. The plan text is
published to the job summary and uploaded as an artifact. Main-branch changes apply dev;
workflow dispatch on `main` selects dev, test, or prod. Configure GitHub Environments
named `dev`, `test`, and `prod`, with required reviewers for test and prod.

Configure these repository secrets: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`,
`AWS_SESSION_TOKEN`, and `DB_PASSWORD`. The temporary AWS session credentials must be
refreshed when the Learner Lab session expires. Set repository variable `TF_STATE_BUCKET`
to `cloud5-tfstate-hamdi-2026`. CI exports `DB_PASSWORD` only as
`TF_VAR_db_password`; there is no OIDC or IAM role creation.

## Costs and limits

NAT Gateway, ALB, EC2 instances, RDS, and public IPv4 addresses incur charges while
running. The NAT Gateway and ALB have hourly/data-based costs; RDS Multi-AZ in prod
costs more than single-AZ. S3 storage, requests, snapshots, and data transfer can also
incur charges. Review AWS pricing and Learner Lab quotas before applying, monitor
spend, and destroy demo infrastructure when finished.

The lab supports only `us-east-1`, limits ASG size in dev/test to 2-4 instances, and may
restrict resource creation through SCPs and service quotas.

## Troubleshooting

- **Expired credentials / `ExpiredToken`:** reactivate the Learner Lab and refresh the
  temporary AWS CLI credentials, including the session token.
- **S3 bucket missing or `AccessDenied`:** confirm the bucket exists in `us-east-1`,
  has the exact environment/account name, and the active session can configure it.
  The lab SCP denies `s3:GetBucketObjectLockConfiguration`; Terraform intentionally
  does not manage `aws_s3_bucket`. If the SCP blocks an individual supported bucket
  configuration resource, remove only that resource after reviewing the exact denial.
- **IAM `AccessDenied`:** keep `existing_instance_profile_name = "LabInstanceProfile"`;
  do not set it to `null` in the Learner Lab.
- **Unhealthy ALB targets:** check the target group health check and port 80 ingress from
  the ALB security group; confirm private app subnets have NAT egress for package install.
- **RDS quota/class error:** confirm `db.t3.micro` availability and RDS instance quota in
  `us-east-1`; do not enable Multi-AZ outside prod unless permitted.
- **State lock / backend error:** check state-bucket access, active sessions, and that
  `use_lockfile` is supported by Terraform >= 1.10. Do not remove a lock while another
  Terraform operation may be active.

## Learner Lab adaptations

- All provider and S3 backend operations use `us-east-1`.
- The EC2 Launch Template uses the existing `LabInstanceProfile`; the security module
  creates its own least-privilege profile only when explicitly passed `null` in a
  different account that permits IAM creation.
- The state and assets buckets are created manually because the lab SCP denies
  `s3:GetBucketObjectLockConfiguration`; Terraform manages only the allowed bucket
  configuration resources and does not declare `aws_s3_bucket`.
- Temporary AWS access key, secret key, and session token are supplied locally or as
  GitHub repository secrets and must be refreshed when expired.
- RDS master password is an explicit sensitive `db_password` variable with no default,
  provided as `TF_VAR_db_password` locally and in CI.
