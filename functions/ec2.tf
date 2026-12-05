resource "aws_instance" "roboshop" {
  count                  = length(var.instances)  #it will take the count value automatically based on howmany values of instances we gave in var.instances
  ami                    = var.ami_id # left and right side names no need to be same.
  instance_type          = var.environment == "dev" ? "t3.micrp" : "t3.small"
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  #tags = var.ec2_tags
  tags = merge(
    var.common_tags,
    {
      Component = var.instances[count.index]
      Name      = var.instances[count.index]
    }
  )
}

resource "aws_security_group" "allow_all" {
  name        = var.sg_name
  description = var.sg_description

  ingress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }
  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge( # merge function
    var.common_tags,
    {
      Name = "allow_all"
    }
  )
}

#functions
# 1) min(1,2,3)   it will gives minimum number.
# 2) max(2,3,4)   it will gives maximum number.
# 3) element(["a", "b", "c"], 1)   it will gives 1st element.
# 4) split(" ", ["devops devsecops"])   it will splits the sentence to words with space.
# 5) join(" ", ["devops", "with", "aws"])   it will join the words to sentence with space.
# 6) merge it will merge the values means adds the value.
# 7) lookup it is used to find already available values.
# 8) toset it will change the list(string) to set.
# 9) length it will count the number of values.
#....etc


