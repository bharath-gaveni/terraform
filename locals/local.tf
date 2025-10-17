
locals {
  instance_type = "t3.micro"
  common_name = "${var.project}-${var.Environment}"
 Amid = data.aws_ami.joindevops.id
  common_for_all = merge(
    var.common_tags,
    {
      Name = "${local.common_name}-demo" # merge will take two maps and give result as union (include all fields)
    }
  )
}


