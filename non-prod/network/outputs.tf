output "vpc_id" {
  value       = module.network.vpc_id
  description = "VPC ID"
}

output "public_subnet_id" {
  value = module.network.public_subnet_id
}

output "security_group_ids" {
  value = module.network.security_group_id
}

