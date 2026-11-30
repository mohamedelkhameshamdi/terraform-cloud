# Module `database`

Deploys an encrypted, non-public MySQL 8.0 RDS instance in the dedicated private DB
subnet group. The master password is required through the sensitive `db_password` input
(normally supplied as `TF_VAR_db_password`) and is never given a default.

## Inputs
`name_prefix`, `db_subnet_ids`, `db_sg_id`, `instance_class`, `engine_version`,
`allocated_storage`, `db_name`, `username`, `db_password`, `multi_az`,
`backup_retention_period`, `deletion_protection`, `skip_final_snapshot`

## Outputs
`endpoint`
