output "bastion_ami" {
  value = data.aws_ami.terraform_bastion_ami.id
}


