module "compute" {
  source             = "../../modules/compute"
  instance_type      = var.instance_type
  ami_id             = data.aws_ami.latest_amazon_linux.id
  subnet_id          = module.network.public_subnet_id
  security_group_ids = [module.security.security_group_id]
}