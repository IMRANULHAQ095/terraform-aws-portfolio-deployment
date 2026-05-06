output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_eip.portfolio_eip.public_ip
}

output "website_url" {
  description = "Website URL"
  value       = "https://${var.domain_name}"
}

output "ec2_instance_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.portfolio.id
}