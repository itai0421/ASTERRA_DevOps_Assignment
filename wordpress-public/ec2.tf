##############################################
# EC2 Instance for Public WordPress
##############################################

resource "aws_instance" "wordpress" {
  ami                    = "ami-0c02fb55956c7d316" # Amazon Linux 2
  instance_type          = "t3.micro"
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [var.public_web_sg_id]
  key_name               = var.key_pair_name

  user_data = file("${path.module}/user-data.sh")

  tags = {
    Name = "${var.project_name}-wordpress"
  }
}

##############################################
# Outputs
##############################################

output "public_ip" {
  description = "Public IP of the WordPress EC2 instance"
  value       = aws_instance.wordpress.public_ip
}

output "public_dns" {
  description = "Public DNS of the WordPress EC2 instance"
  value       = aws_instance.wordpress.public_dns
}
