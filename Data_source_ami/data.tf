data "aws_ami" "joindevops" {
  owners           = ["973714476881"]
  most_recent = true

  filter {
    name   = "name"
    values = ["RHEL-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}




# data "aws_instance" "mongodb" {
#   instance_id = "i-instanceid"
# }







# output "instance_output" {
#     value = data.aws_instance.foo
  
# }

# output "aws_ami_output" {
#   value = data.aws_ami.joindevops.id
# }