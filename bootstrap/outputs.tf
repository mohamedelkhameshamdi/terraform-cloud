output "state_bucket_name" {
  description = "Use this value with: terraform init -backend-config=\"bucket=<value>\""
  value       = aws_s3_bucket.state.id
}
