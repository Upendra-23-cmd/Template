terraform {
    required_version = ">=1.2"
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 4.0"
        }
    }
}

provider "aws" {
    region = "us-east-1"
    default_tags {
        tags = {
            Enviroment = "production"
            project = "template-development"
        }
    }
}

resource "aws_launch_template" "my_launch_template" {
    name_prefix = "my-template"
    image_id = var.ami_id
    instance_type = var.instance_type
    key_name =aws_key_pair.my_temp_key.key_name
    
    network_interfaces {
        associate_public_ip_address = true
        subnet_id = aws_subnet.public_subnet.id
        security_groups = [aws_security_group.my_security_group.id]
    }
    
    block_device_mappings {
        device_name = "/dev/xvda"
        ebs {
            volume_size = var.root_volume_size
            volume_type = var.root_volume_type
        }
    }
       user_data =base64encode(<<-EOF
                #!/bin/bash
                sudo apt update -y
                sudo apt install nginx -y
                sudo systemctl start nginx 
                sudo systemctl enable nginx
                EOF
       )
    
    tags = {
        Name = "my-launch-template-instance"
    }
    
}

resource "aws_instance" "my_instance" {
    launch_template {
        id = aws_launch_template.my_launch_template.id
        version = "$Latest"
    }
    tags = {
        Name = "instance-from-template"
    }
}