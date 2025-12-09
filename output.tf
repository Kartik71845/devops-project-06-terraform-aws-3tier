output "web_ec2_public_ip" {
  description = "Public IP of the web server EC2 instance"
  value       = aws_instance.web_ec2.public_ip
}

output "app_ec2_private_ip" {
  description = "Private IP of the application server EC2 instance"
  value       = aws_instance.app_ec2.private_ip
}

output "rds_endpoint" {
  description = "Endpoint of the MySQL RDS instance"
  value       = aws_db_instance.mysql_db.endpoint
}