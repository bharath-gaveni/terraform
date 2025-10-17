resource "aws_instance" "terraform" {
    vpc_security_group_ids = [aws_security_group.allow_all.id]
    ami = local.Amid
    instance_type = local.instance_type

  tags = local.common_for_all

}

resource "aws_security_group" "allow_all" {
  name        = "${local.common_name}-allow-all-security-group"

  tags = merge(
    var.common_tags,
    {
      Name = "${local.common_name}-allow-all-display-name" # merge will take two maps and give result as union (include all fields)
    }
  )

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