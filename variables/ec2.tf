resource "aws_instance" "terraform" {
    vpc_security_group_ids = [aws_security_group.allow_all.id]
    ami = var.am_id
    instance_type = var.instance_type

    tags = var.ec2_tags
}


resource "aws_security_group" "allow_all" {
  name        = var.sg_name

  tags = var.dis_Name

   ingress {
    from_port        = var.ingress_from_port
    to_port          = var.ingress_to_port
    protocol         = var.all_protocol # allow all ports like ssh tcp 
    cidr_blocks      = var.traffic
  }

   egress {
    from_port        = var.egress_from_port
    to_port          = var.egress_to_port
    protocol         = var.all_protocol
    cidr_blocks      = var.traffic
  }

}