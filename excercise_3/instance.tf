resource "aws_instance" "web" {
  ami                    = var.amiID[var.region]
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.dove-sg.id]
  availability_zone      = var.zona_a

  tags = {
    Name    = "Dove-web"
    Project = "Dove"
  }
}

resource "aws_ec2_instance_state" "web-state-test" {
  instance_id = aws_instance.web.id
  state       = "running"
}
