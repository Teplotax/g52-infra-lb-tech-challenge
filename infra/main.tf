resource "aws_security_group" "nlb_security_group" {
  name = local.security_group_name
  description = "Security group for the public NLB fronting the ECS service"
  vpc_id = var.vpc_id

  ingress {
    description = "Allow container port traffic from the internet"
    from_port   = 8080
    to_port     = 8090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow keycloak token endpoint traffic from the internet"
    from_port   = 9000
    to_port     = 9000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow mailpit web UI traffic from the internet"
    from_port   = 8025
    to_port     = 8025
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = local.security_group_tags
}

resource "aws_lb" "loadbalancer" {
  name = var.load_balancer_name
  internal = false
  load_balancer_type = "network"
  subnets = var.subnets
  security_groups = [aws_security_group.nlb_security_group.id]
  enable_deletion_protection = false
  enable_cross_zone_load_balancing = true
  tags = local.lb_tags
}
