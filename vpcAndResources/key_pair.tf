# Create SSH key pair for instance access
resource "aws_key_pair" "dove-key" {
  key_name   = var.key_name
  public_key = var.public_keys[var.key_name]
}
