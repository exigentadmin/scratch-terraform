resource "aws_vpc" "vpc_SageMaker" {
  cidr_block         = var.cidr_block
  enable_dns_support = "true"

  tags = {
    Name = "vpc_SageMaker"
  }
}

resource "aws_subnet" "SageMaker_subnets" {
  count             = length(var.subnet_cidrs)
  vpc_id            = aws_vpc.vpc_SageMaker.id
  cidr_block        = element(var.subnet_cidrs, count.index)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name = "SageMaker Subnet ${count.index + 1}"
  }
}

resource "aws_internet_gateway" "SageMaker_igw" {
  vpc_id = aws_vpc.vpc_SageMaker.id

  tags = {
    Name = "igw_SageMaker"
  }
}

resource "aws_internet_gateway_attachment" "SageMaker_igw_attachment" {
  internet_gateway_id = aws_internet_gateway.SageMaker_igw.id
  vpc_id              = aws_vpc.vpc_SageMaker.id
}
