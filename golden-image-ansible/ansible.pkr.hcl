packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

source "amazon-ebs" "rhel9_ansible" {
  ami_name      = "golden-image-ansible"
  instance_type = "t3.small"
  region        = "us-east-1"
  source_ami    = "ami-0055977a6e828a4f4"
  ssh_username  = "ec2-user"
  ssh_password  = "DevOps321"
}
build {
  name = "golden-image-ansible"
  sources = [
    "source.amazon-ebs.rhel9_ansible"
  ]
  provisioner "shell" {
    inline = [
      "sudo pip3 install ansible hvac"
    ]
  }
}

