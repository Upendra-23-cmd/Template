variable "ami_id" {
    description = " The AMI ID to use for the ec2 instance"
    type        = string
    default    = "ami-0c94855ba95c71c99"
}

variable "instance_type" {
    description = "type of hardware configuration to use for the ec2 instance"
    type        = string
    default     = "t2.micro"
}

variable "root_volume_size" {
    description = "Size of the root volume in GB"
    type       = number
    default = 8
}

variable root_volume_type {
    description = "The type of the root volume"
    type = string
    default = "gp3"
}

