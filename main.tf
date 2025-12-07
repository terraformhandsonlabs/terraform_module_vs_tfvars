provider "aws" {
  region = "ap-south-1"
}

module "infra" {
  source        = "./modules/infra"
  env_name      = var.env_name
  ami_id        = var.ami_id
  instance_type = var.instance_type
}