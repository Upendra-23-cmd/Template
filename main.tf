terraform {
    required_version = ">=1.2"
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 4.0"
        }
    }
}

resource "aws_launch_template" "my_launch_template" {
    name_prefix = "my-template"
    image_id = var.ami_id
    instance_type = var.instance_type
    key_name =aws_key_pair.my_temp_key.key_name
    vpc_security_group_ids = [aws_security_group.my_security_group.id]
    
    block_device_mappings {
        device_name = "/dev/xvda"
        ebs {
            volume_size = var.root_volume_size
            volume_type = var.root_volume_type
        }
    }
}

resource "aws_instance" "my_instance" {
    subnet_id = aws.subnet.public_subnet.id
    launch_template {
        id = aws_launch_template.my_launch_template.id
        version = "$Latest"
    }
    user_data = <<-EOF
                #!/bin/bash
                sudo apt update -y
                sudo apt install nginx -y
                EOF
    
}