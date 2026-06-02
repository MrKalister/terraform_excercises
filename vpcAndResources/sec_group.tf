# Security group for the web instance
resource "aws_security_group" "dove-sg" {
  vpc_id      = aws_vpc.dove.id
  name        = "dove-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"

  tags = {
    Name = "dove-sg"
  }
}

# Ingress rules - allow incoming traffic
resource "aws_vpc_security_group_ingress_rule" "ssh-from-myip" {
  security_group_id = aws_security_group.dove-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow-http-ipv4" {
  security_group_id = aws_security_group.dove-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow-http-ipv6" {
  security_group_id = aws_security_group.dove-sg.id
  cidr_ipv6         = "::/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# Egress rules - allow outgoing traffic
resource "aws_vpc_security_group_egress_rule" "allow-outbound-ipv4" {
  security_group_id = aws_security_group.dove-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow-outbound-ipv6" {
  security_group_id = aws_security_group.dove-sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
