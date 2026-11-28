# Module `database`

Encrypted private RDS MySQL instance in a dedicated subnet group. The master password is generated and kept by AWS in Secrets Manager.

## Inputs
`name_prefix`, `db_subnet_ids`, `db_sg_id`, `instance_class`, `engine_version`, `allocated_storage`, `db_name`, `username`, `multi_az`, `backup_retention_period`, `deletion_protection`, `skip_final_snapshot`

## Outputs
`endpoint`, `master_user_secret_arn`

## Example
```hcl
module "database" {
  source = "../../modules/database"
  # see environments/dev/main.tf for a complete call
}
```
