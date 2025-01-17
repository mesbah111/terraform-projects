provider "aws" {
  profile = var.aws_profile
}


# Declare the data source
data "aws_availability_zones" "available" {
  state = "available"
}


resource "aws_vpc" "terraform_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true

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




resource "aws_internet_gateway" "terraform-igw" {
  vpc_id = aws_vpc.terraform_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}



resource "aws_route_table" "terraform-public-rtb" {
  vpc_id = aws_vpc.terraform_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terraform-igw.id
  }

  tags = {
    Name = "${var.project_name}-public-rtb"
  }
}


resource "aws_route_table_association" "rtb-assoc-pub_sub1" {
  route_table_id = aws_route_table.terraform-public-rtb.id
  subnet_id      = aws_subnet.terraform-public-subnet-1.id
}



resource "aws_route_table_association" "rtb-assoc-pub_sub2" {
  route_table_id = aws_route_table.terraform-public-rtb.id
  subnet_id      = aws_subnet.terraform-public-subnet-2.id
}



resource "aws_route_table_association" "rtb-assoc-pub_sub3" {
  route_table_id = aws_route_table.terraform-public-rtb.id
  subnet_id      = aws_subnet.terraform-public-subnet-3.id
}


resource "aws_eip" "terraform-eip1" {
  depends_on = [aws_internet_gateway.terraform-igw]
  tags = {
    Name = "${var.project_name}-eip1"
  }

}



resource "aws_eip" "terraform-eip2" {
  depends_on = [aws_internet_gateway.terraform-igw]
  tags = {
    Name = "${var.project_name}-eip2"
  }

}



resource "aws_eip" "terraform-eip3" {
  depends_on = [aws_internet_gateway.terraform-igw]
  tags = {
    Name = "${var.project_name}-eip3"
  }

}



resource "aws_nat_gateway" "terraform-natgw1" {
  allocation_id = aws_eip.terraform-eip1.id
  subnet_id     = aws_subnet.terraform-public-subnet-1.id

  tags = {
    Name = "${var.project_name}-natgw1"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.terraform-igw]
}



resource "aws_nat_gateway" "terraform-natgw2" {
  allocation_id = aws_eip.terraform-eip2.id
  subnet_id     = aws_subnet.terraform-public-subnet-2.id

  tags = {
    Name = "${var.project_name}-natgw2"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.terraform-igw]
}




resource "aws_nat_gateway" "terraform-natgw3" {
  allocation_id = aws_eip.terraform-eip3.id
  subnet_id     = aws_subnet.terraform-public-subnet-3.id

  tags = {
    Name = "${var.project_name}-natgw3"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.terraform-igw]
}




resource "aws_route_table" "terraform-private-rtb1" {
  vpc_id = aws_vpc.terraform_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.terraform-natgw1.id
  }

  tags = {
    Name = "${var.project_name}-private-rtb1"
  }
}



resource "aws_route_table_association" "rtb-assoc-priv_sub1" {
  route_table_id = aws_route_table.terraform-private-rtb1.id
  subnet_id      = aws_subnet.terraform-private-subnet-1.id
}




resource "aws_route_table" "terraform-private-rtb2" {
  vpc_id = aws_vpc.terraform_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.terraform-natgw2.id
  }

  tags = {
    Name = "${var.project_name}-private-rtb2"
  }
}



resource "aws_route_table_association" "rtb-assoc-priv_sub2" {
  route_table_id = aws_route_table.terraform-private-rtb2.id
  subnet_id      = aws_subnet.terraform-private-subnet-2.id
}




resource "aws_route_table" "terraform-private-rtb3" {
  vpc_id = aws_vpc.terraform_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.terraform-natgw3.id
  }

  tags = {
    Name = "${var.project_name}-private-rtb3"
  }
}



resource "aws_route_table_association" "rtb-assoc-priv_sub3" {
  route_table_id = aws_route_table.terraform-private-rtb3.id
  subnet_id      = aws_subnet.terraform-private-subnet-3.id
}



resource "aws_security_group" "terraform_bastion_sg" {
  name        = "allow_ssh_sg"
  vpc_id      = aws_vpc.terraform_vpc.id

  tags = {
    Name = "${var.project_name}-bastion_sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ingress_ssh" {
  security_group_id = aws_security_group.terraform_bastion_sg.id
  cidr_ipv4         = var.ssh_cidr
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}


resource "aws_vpc_security_group_egress_rule" "allow_egress_ssh" {
  security_group_id = aws_security_group.terraform_bastion_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}



data "aws_ami" "terraform_bastion_ami" {
  most_recent      = true
  owners           = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.6.20250107.0-kernel-6.1-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "block-device-mapping.volume-type"
    values = ["gp3"]
  }

}

output "terraform_ami" {
 value = data.aws_ami.terraform_bastion_ami.id
}

resource "aws_key_pair" "terraform_bastion_keypair" {
  key_name   = "${var.project_name}-bastion_keypair"
  public_key = file(var.public_key_location)
}


resource "aws_instance" "terraform_bastion_host" {
  ami           = data.aws_ami.terraform_bastion_ami.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.terraform-public-subnet-1.id
  vpc_security_group_ids = [aws_security_group.terraform_bastion_sg.id]
  key_name      = aws_key_pair.terraform_bastion_keypair.key_name

  tags = {
    Name = "${var.project_name}-bastion_host"
  }
}
