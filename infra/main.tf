resource "aws_lb" "loadbalancer" {
  name = var.load_balancer_name
  internal = true
  load_balancer_type = "network"
  subnets = var.subnets
  enable_deletion_protection = false
  enable_cross_zone_load_balancing = true
  tags = local.lb_tags
}

resource "aws_api_gateway_vpc_link" "vpc_link" {
  name = local.vpc_link_name
  description = "VPC link to integrate API Gateway"
  target_arns = [aws_lb.loadbalancer.arn]
  tags = local.vpc_link_tags
}

resource "aws_security_group" "nlb_security_group" {
  name = local.security_group_name
  description = "Security group to allow traffic from API Gateway"
  vpc_id = var.vpc_id

  ingress {
    description = "Allow HTTP traffic from API Gateway"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = var.cidr_blocks
  }

  ingress {
    description = "Allow HTTPS traffic from API Gateway"
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = var.cidr_blocks
  }

  ingress {
    from_port   = 8080
    to_port     = 8090
    protocol    = "tcp"
    cidr_blocks = var.cidr_blocks  # your VPC CIDR
  }

  egress {
    description = "Allow all outbound traffic"
    from_port = 0
    to_port = 0
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = local.security_group_tags
}

provider "aws" {
  region = var.aws_region
}

terraform {
  backend "s3" {}
}