resource "aws_vpc" "vpc-SageMaker" {
  cidr_block         = var.cidr_block
    enable_dns_support = true


  tags = {
    Name = "vpc-SageMaker"
  }
}

resource "aws_subnet" "subnet-SageMaker-1" {
  vpc_id     = aws_vpc.vpc-SageMaker.id
    availability_zone = "us-east-1a"
  cidr_block = "172.29.0.0/24"

  tags = {
    Name = "subnet-SageMaker-1"
  }
}

