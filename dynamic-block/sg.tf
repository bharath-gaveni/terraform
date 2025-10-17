resource "aws_security_group" "allow_all" {
  name        = "security-allow-all"

  tags = {
    Name = "Display-allow-all"
  }

  dynamic "ingress" {
    for_each = toset(var.ingress_ports)
    content {
    from_port        = ingress.value
    to_port          = ingress.value
    protocol         = "tcp" # allow all ports like ssh tcp 
    cidr_blocks      = ["0.0.0.0/0"]    
    }
  }

   egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}