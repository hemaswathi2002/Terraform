provider "aws" {
  region  = var.aws_region
}

module "network" {
  source             = "../../modules/network"
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  common_tags        = var.common_tags
  route_table       = var.route_table
}

module "compute" {
  source             = "../../modules/compute"
  instance_type      = var.instance_type
  ami_id             = data.aws_ami.latest_amazon_linux.id
  subnet_id          = module.network.public_subnet_id
  security_group_ids = [module.network.security_group_id]
  depends_on = [ module.network ]
}


