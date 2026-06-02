# Query latest Ubuntu 22.04 AMI from Canonical
data "aws_ami" "amiID" {
  most_recent = true
  owners      = ["099720109477"] # Canonical (Ubuntu publisher)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

output "instance_id" {
  description = "AMI ID of ubuntu image"
  value       = data.aws_ami.amiID.id
}
