provider "aws" {
    region = "us-east-1"
    default_tags {
        tags = {
            Name = "security-group-setup"
            Enviroment = "traffic-control"
        }
    }
}

resource "aws_security_group" "my_security_group" {
    name = "my-sg"
    description = "security group for my instances"
    vpc_id = aws_vpc.temp.vpc.id

    # INBOUND RULES
    ingress {
        description = "Allow SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    # OUTBOUND RULES
    egress {
        description = "Allow all outbound traffic"
        from_port = 0 
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "my-security-group"
    }
}