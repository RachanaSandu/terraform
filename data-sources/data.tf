data "aws_ami" "joindevops" {
  owners      = ["973714476881"]
  most_recent = true

  filter {
    name   = "name"
    values = ["RHEL-9-Devops-Practice"]
  }
  # there is a chance if anyone can create same name of "RHEL-9-Devops-Practice", so we use ownerid and filters
  filter {
    name   = "root_device_type"
    values = ["ebs"]
  }

  filter {
    name   = "virtuaization_type"
    values = ["hvm"]
  }
}

output "ami_id" {
  value = data.aws_ami.joindevops.id # using .id we can get only ami_id
  #value = data.aws_ami.joindevops   
}

