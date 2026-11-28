# Module `security`

Security Groups (ALB -> app -> DB chain) and the instance IAM role (SSM access + least-privilege S3 policy). No SSH.

## Inputs
`name_prefix`, `vpc_id`, `app_port`, `db_port`, `s3_bucket_arn`

## Outputs
`alb_sg_id`, `app_sg_id`, `db_sg_id`, `instance_profile_name`

## Example
```hcl
module "security" {
  source = "../../modules/security"
  # see environments/dev/main.tf for a complete call
}
```
