output "app_url" {
  description = "URL of the application through the load balancer."
  value       = "http://${module.load_balancer.alb_dns_name}"
}

output "vpc_id" {
  description = "ID of the VPC."
  value       = module.network.vpc_id
}

output "asg_name" {
  description = "Name of the Auto Scaling Group."
  value       = module.compute.asg_name
}

output "db_endpoint" {
  description = "Private endpoint of the RDS database."
  value       = module.database.endpoint
}

output "db_master_secret_arn" {
  description = "Secrets Manager secret holding the RDS master password."
  value       = module.database.master_user_secret_arn
}

output "assets_bucket" {
  description = "Name of the S3 assets bucket."
  value       = module.storage.bucket_name
}
