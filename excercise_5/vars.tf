variable "region" {
  default = "us-east-1"
  type    = string
}

variable "zona_a" {
  type    = string
  default = "us-east-1a"
}

variable "amiID" {
  type = map(string)
  default = {
    us-east-1 = "ami-091138d0f0d41ff90"
    us-east-2 = "ami-0fe18bc3cfa53a248"
  }
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type    = string
  default = "dove-key"
}

variable "public_keys" {
  type = map(string)
  default = {
    dove-key = "put_here_your_public_key"
  }
}

variable "webuser" {
  type    = string
  default = "ubuntu"
}

variable "myip" {
  type    = string
  default = "your_ip/32"
}