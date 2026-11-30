output "endpoint" {
  description = "Connection endpoint of the database (private)."
  value       = aws_db_instance.this.endpoint
}
