# AWS region for resources
variable "region" {
  default = "us-east-1"
  type    = string
}

# Availability zone for the instance
variable "zona_a" {
  type    = string
  default = "us-east-1a"
}

# AMI IDs per region (Ubuntu images)
variable "amiID" {
  type = map(string)
  default = {
    us-east-1 = "ami-091138d0f0d41ff90"
    us-east-2 = "ami-0fe18bc3cfa53a248"
  }
}

# EC2 instance size
variable "instance_type" {
  type    = string
  default = "t3.micro"
}

# SSH key pair name
variable "key_name" {
  type    = string
  default = "dove-key"
}

# Public SSH keys (update with your actual key)
variable "public_keys" {
  type = map(string)
  default = {
    dove-key = "put_here_your_public_key"
  }
}

# Default user for SSH connection
variable "webuser" {
  type    = string
  default = "ubuntu"
}

# Your IP for SSH access (update with your actual IP/32)
variable "myip" {
  type    = string
  default = "your_ip/32"
}