output "alb_sg_id" {
  description = "Security group ID of the load balancer."
  value       = aws_security_group.alb.id
}

output "app_sg_id" {
  description = "Security group ID of the application instances."
  value       = aws_security_group.app.id
}

output "db_sg_id" {
  description = "Security group ID of the database."
  value       = aws_security_group.db.id
}

output "instance_profile_name" {
  description = "IAM instance profile attached to the application instances."
  value       = aws_iam_instance_profile.app.name
}
