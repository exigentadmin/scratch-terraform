resource "aws_vpc" "main" {
    cidr_block = "172.29.0.0/16"
    enable_dns_support = true
    name = "vpc-SageMaker"

    tags = {
        Name = "SageMaker"
    }
}

