resource "aws_security_group" "virza-sg" {
  name        = "virza-sg"
  vpc_id      = aws_vpc.virza_vpc.id

  tags = {
    Name = "virza-sg"
  }
}

# http inbound
resource "aws_vpc_security_group_ingress_rule" "allow_virza_ipv4" {
  security_group_id = aws_security_group.virza-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# ssh inbound
resource "aws_vpc_security_group_ingress_rule" "allow_virza_ssh_ipv4" {
  security_group_id = aws_security_group.virza-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

# MYSQL/AURORA inbound
resource "aws_vpc_security_group_ingress_rule" "allow_virza_mysql_ipv4" {
  security_group_id = aws_security_group.virza-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 3306
  ip_protocol       = "tcp"
  to_port           = 3306
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.virza-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}