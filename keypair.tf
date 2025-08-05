#using an existing key pair

data "aws_key_pair" "selected_key_pair" {
  key_name = "linux-key"
}