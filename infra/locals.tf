locals {
  squad    = "grupo-52"
  vpc_link_name = "application-name-lb"
  security_group_name = "application-name-sg"

  common_tags = {
    environment = var.environment
    squad = local.squad
  }

  lb_tags = merge(local.common_tags,
    {
      resource = "elb-load-balancer"
      service = var.load_balancer_name
    })

  vpc_link_tags = merge(local.common_tags,
    {
      resource = "api-gateway-vpc-link"
      service = local.vpc_link_name
    })

  security_group_tags = merge(local.common_tags,
    {
      resource = "ec2-security-group"
      service = local.security_group_name
    })
}
