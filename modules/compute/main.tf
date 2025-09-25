resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_group_ids

  tags = merge(var.common_tags, { Name = "ec2" })

  lifecycle {
    create_before_destroy = true
    ignore_changes        = [ami]
  }

  provisioner "local-exec" {
    command = "echo Instance ${self.public_ip} created"
  }
}

