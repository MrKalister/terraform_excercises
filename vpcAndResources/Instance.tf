# Create EC2 instance with provisioners
resource "aws_instance" "web" {
  ami                    = var.amiID[var.region]
  instance_type          = "t3.micro"
  key_name               = "dove-key"
  subnet_id              = aws_subnet.dove-pub-1.id
  vpc_security_group_ids = [aws_security_group.dove-sg.id]
  availability_zone      = var.ZONE1

  tags = {
    Name    = "Dove-web"
    Project = "Dove"
  }

  # Copy setup script to instance
  provisioner "file" {
    source      = "web.sh"
    destination = "/tmp/web.sh"
  }

  # SSH connection settings for provisioners
  connection {
    type        = "ssh"
    user        = var.webuser
    private_key = file("dove-key")
    host        = self.public_ip
  }

  # Run setup script on instance
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/web.sh",
      "sudo /tmp/web.sh",
    ]
  }

  # Save IPs to local files
  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ips.txt"
  }

  provisioner "local-exec" {
    command = "echo ${self.public_ip} >> public_ips.txt"
  }
}

# Ensure instance stays running
resource "aws_ec2_instance_state" "web-state" {
  instance_id = aws_instance.web.id
  state       = "running"
}

output "WebPublicIp" {
  description = "Public IP of instance"
  value       = aws_instance.web.public_ip
}

output "WebPrivateIp" {
  description = "Private IP of instance"
  value       = aws_instance.web.private_ip
}
