module "tfe" {
  source = "../../shared/terraform/multipass-compute"

  ansible_group_name   = "tfe"
  instance_count       = 1
  instance_cpus        = 4
  instance_image       = "trixie"
  instance_memory      = "6GiB"
  instance_name_prefix = "tfe"
  instance_ssh_key     = file("~/.ssh/id_rsa.pub")
}

output "msg" {
  value = <<EOH
SSH:          ssh ${module.tfe.instance_ips[0]}
TFE UI:       https://${replace(module.tfe.instance_ips[0], ".", "-")}.jrasell.test
RustFS UI:    http://${module.tfe.instance_ips[0]}:9001
EOH
}

output "addresses" {
  description = "List of TFE instance IP addresses."
  value       = module.tfe.instance_ips
}
