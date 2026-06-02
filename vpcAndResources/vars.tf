# AWS region for resources
variable "region" {
  type    = string
  default = "us-east-2"
}

# AMI IDs per region (Ubuntu images)
variable "amiID" {
  type = map(string)
  default = {
    us-east-1 = "ami-091138d0f0d41ff90"
    us-east-2 = "ami-0fe18bc3cfa53a248"
  }
}

# EC2 instance type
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

# Your IP for SSH access (update with your actual IP)
variable "myip" {
  type    = string
  default = "your_ip/32"
}

# Availability zones
variable "ZONE1" {
  default = "us-east-2a"
}

variable "ZONE2" {
  default = "us-east-2b"
}

variable "ZONE3" {
  default = "us-east-2c"
}