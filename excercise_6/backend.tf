terraform {
  backend "s3" {
    bucket = "amzn-uniq-100526"
    key    = "terraform/state.tfstate"
    region = "us-east-1"
  }
}
