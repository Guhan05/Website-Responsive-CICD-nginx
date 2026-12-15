output "instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.website.id
}

output "public_ip" {
  description = "Public IPv4 address of the EC2 instance."
  value       = aws_instance.website.public_ip
}

output "website_url" {
  description = "HTTP URL of the deployed website."
  value       = "http://${aws_instance.website.public_ip}/"
}
