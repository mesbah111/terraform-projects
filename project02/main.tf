provider "aws" {
  profile                  = var.aws_profile
}

variable aws_profile {}
variable project_name {}
variable vpc_cidr {}
variable public_subnet1_cidr {}
variable public_subnet2_cidr {}
variable public_subnet3_cidr {}
variable private_subnet1_cidr {}
variable private_subnet2_cidr {}
variable private_subnet3_cidr {}


# Declare the data source
data "aws_availability_zones" "available" {
  state = "available"
}


resource "aws_vpc" "terraform_vpc" {
  cidr_block       = var.vpc_cidr

  tags = {
    Name = "${var.project_name}-vpc"
  }
}


resource "aws_subnet" "terraform-public-subnet-1" {
  availability_zone = data.aws_availability_zones.available.names[0]
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.public_subnet1_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-1"
  }
}


resource "aws_subnet" "terraform-public-subnet-2" {
  availability_zone = data.aws_availability_zones.available.names[1]
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.public_subnet2_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-2"
  }
}



resource "aws_subnet" "terraform-public-subnet-3" {
  availability_zone = data.aws_availability_zones.available.names[2]
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.public_subnet3_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-3"
  }
}



resource "aws_subnet" "terraform-private-subnet-1" {
  availability_zone = data.aws_availability_zones.available.names[0]
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.private_subnet1_cidr

  tags = {
    Name = "${var.project_name}-private-subnet-1"
  }
}



resource "aws_subnet" "terraform-private-subnet-2" {
  availability_zone = data.aws_availability_zones.available.names[1]
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.private_subnet2_cidr

  tags = {
    Name = "${var.project_name}-private-subnet-2"
  }
}



resource "aws_subnet" "terraform-private-subnet-3" {
  availability_zone = data.aws_availability_zones.available.names[2]
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.private_subnet3_cidr

  tags = {
    Name = "${var.project_name}-private-subnet-3"
  }
}

