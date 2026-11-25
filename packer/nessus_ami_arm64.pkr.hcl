source "amazon-ebs" "nessus_arm64" {
  ami_block_device_mappings {
    delete_on_termination = true
    device_name           = "/dev/xvda"
    encrypted             = true
    volume_size           = 8
    volume_type           = "gp3"
  }
  ami_name      = "${var.ami_prefix}-nessus-hvm-${local.timestamp}-arm64-ebs"
  ami_regions   = var.ami_regions
  instance_type = "m6g.large"
  launch_block_device_mappings {
    delete_on_termination = true
    device_name           = "/dev/xvda"
    encrypted             = true
    volume_size           = 8
    volume_type           = "gp3"
  }
  region       = var.build_region
  source_ami   = data.amazon-ami.ubuntu_server_noble_arm64.id
  ssh_username = "ubuntu"
  tags = {
    Application   = "Cyber Hygiene"
    Architecture  = "arm64"
    Base_AMI_Name = data.amazon-ami.ubuntu_server_noble_arm64.name
    OS_Version    = "Ubuntu Noble Numbat"
    Pre_Release   = var.is_prerelease
    Release       = "Latest"
    Team          = "VM Fusion - Development"
  }
  temporary_key_pair_type = "ed25519"
}
