packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = ">= 1.2.0"
    }
  }
}

# --- Source block: defines how AMI is built ---
source "amazon-ebs" "frontend" {
  region           = "ap-south-1"
  source_ami       = "ami-02b8269d5e85954ef"
  instance_type    = "t3.medium"
  ssh_username     = "ubuntu"
  ami_name         = "frontend-image-{{timestamp}}"
}

# --- Build block: runs provisioners in sequence ---
build {
  name    = "frontend-build"
  sources = ["source.amazon-ebs.frontend"]

  provisioner "shell" {
    script = "install_node.sh"
  }

  provisioner "shell" {
    script = "deploy_app.sh"
  }
}
