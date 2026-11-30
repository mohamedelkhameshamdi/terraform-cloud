# Module `security`

Creates the ALB -> app -> DB security-group chain with no SSH ingress. It uses
`existing_instance_profile_name` when supplied (the default is `LabInstanceProfile`).
Set it to `null` only in accounts where Terraform is permitted to create the optional
least-privilege role and instance profile.

## Inputs
`name_prefix`, `vpc_id`, `app_port`, `db_port`, `s3_bucket_arn`,
`existing_instance_profile_name`

## Outputs
`alb_sg_id`, `app_sg_id`, `db_sg_id`, `instance_profile_name`
