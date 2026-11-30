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

output "assets_bucket" {
  description = "Name of the S3 assets bucket."
  value       = module.storage.bucket_name
}
