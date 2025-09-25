output "ec2_public_ip" {
  value       = module.compute.instance_public_ip
  description = "Public IP of EC2 instance"
}

output "public_subnet_id" {
  value = module.compute.public_subnet_id
}