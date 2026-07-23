output "nlb_arn" {
  value = aws_lb.loadbalancer.arn
}

output "nlb_dns_name" {
  value = aws_lb.loadbalancer.dns_name
}