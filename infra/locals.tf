locals {
  project = "tech-challenge"
  squad    = "grupo-52"
  sigla   = "g52"
  vpc_link_name = var.load_balancer_name
  security_group_name = "${local.project}-sg"

  common_tags = {
    environment = var.environment
    squad       = local.squad
    sigla       = local.sigla
    project     = local.project
  }

  lb_tags = {
      resource = "elb-load-balancer"
      service = var.load_balancer_name
    }

  vpc_link_tags = {
      resource = "api-gateway-vpc-link"
      service = local.vpc_link_name
    }

  security_group_tags = {
      resource = "ec2-security-group"
      service = local.security_group_name
    }
}
