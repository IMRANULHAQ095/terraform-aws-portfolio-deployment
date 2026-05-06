data "aws_route53_zone" "portfolio_zone" {
  name         = var.domain_name
  private_zone = false
}

resource "aws_route53_record" "root" {
  zone_id = data.aws_route53_zone.portfolio_zone.zone_id
  name    = var.domain_name
  type    = "A"
  ttl     = 300

  records = [aws_eip.portfolio_eip.public_ip]
}

resource "aws_route53_record" "www" {
  zone_id = data.aws_route53_zone.portfolio_zone.zone_id
  name    = "www.${var.domain_name}"
  type    = "CNAME"
  ttl     = 300

  records = [var.domain_name]
}