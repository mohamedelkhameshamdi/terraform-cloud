# Module `storage`

Private S3 bucket: versioning, SSE, public access blocked, TLS-only policy and lifecycle rules.

## Inputs
`name_prefix`, `force_destroy`, `log_expiration_days`

## Outputs
`bucket_name`, `bucket_arn`

## Example
```hcl
module "storage" {
  source = "../../modules/storage"
  # see environments/dev/main.tf for a complete call
}
```
