provider "aws" {
  region = "us-east-1"
}

locals {
  ambientes = {
    app1 = {
      vpc_name      = "vpc-app1"
      cidr_block    = "10.1.0.0/16"
      instance_name = "ec2-jose"
    }
    app2 = {
      vpc_name      = "vpc-app2"
      cidr_block    = "10.2.0.0/16"
      instance_name = "ec2-vanessa"
    }
    app3 = {
      vpc_name      = "vpc-app3"
      cidr_block    = "10.3.0.0/16"
      instance_name = "ec2-carlos"
    }
    app4 = {
      vpc_name      = "vpc-app4"
      cidr_block    = "10.4.0.0/16"
      instance_name = "ec2-alexandre"
    }
  }
}

module "vpc" {
  for_each = local.ambientes
  source   = "./modules/vpc"

  vpc_name   = each.value.vpc_name
  cidr_block = each.value.cidr_block
}

module "ec2" {
  for_each = local.ambientes
  source   = "./modules/ec2"

  instance_name = each.value.instance_name
  vpc_id        = module.vpc[each.key].vpc_id
  subnet_id     = module.vpc[each.key].subnet_id
}