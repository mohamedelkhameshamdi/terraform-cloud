# Module `storage`

Configures a manually created private S3 assets bucket. It does not declare or read an
`aws_s3_bucket` resource: the Learner Lab SCP denies the object-lock configuration API
used during bucket-resource refresh.

The module manages bucket versioning, AES256 server-side encryption, public access
blocking, lifecycle cleanup (logs after 90 days, noncurrent versions after 30 days,
incomplete multipart uploads after 7 days), and a TLS-only bucket policy. `create_bucket`
is retained as an explicit guard and must remain `false`; provision buckets with the AWS CLI.

## Inputs
`bucket_name`, `create_bucket` (must be false), `log_expiration_days`,
`noncurrent_expiration_days`, `abort_multipart_days`

## Outputs
`bucket_name`, `bucket_arn`
