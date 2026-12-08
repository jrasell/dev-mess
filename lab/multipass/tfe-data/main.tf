module "tfe_data" {
  source = "../../shared/terraform/multipass-compute"

  ansible_group_name   = "tfe_data"
  instance_count       = 1
  instance_cpus        = 2
  instance_image       = "trixie"
  instance_memory      = "4GiB"
  instance_name_prefix = "tfe-data"
  instance_ssh_key     = file("~/.ssh/id_rsa.pub")
}

output "address" {
  description = "IP address of the TFE data VM."
  value       = module.tfe_data.instance_ips[0]
}
