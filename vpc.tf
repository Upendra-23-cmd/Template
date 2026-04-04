provider "aws" {
    region = "us-east-1"
    default_tags {
        tags = {
            Name = "vpc-setup"
            Enviroment = "horizontal-scaling"
        }
    }
}

resource "aws_vpc" "temp_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "temp-vpc"
    }
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.temp_vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "us-east-1a"
    tags = {
        Name = "public-subnet"
    }
}

resource "aws_internet_gateway" "temp_igw" {
    vpc_id = aws_vpc.temp_vpc.id
    tags = {
        Name = "temp-igw"
    }
}

resource "aws_route_table" "temp_route" {
    vpc_id = aws_vpc.temp_vpc.id
    route = {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.temp_igw.id
    }
}

resource "aws_route_table_association" "public_association" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.temp_route.id
}