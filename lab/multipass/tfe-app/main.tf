variable "instance_count" {
  description = "Number of TFE application instances to deploy."
  type        = number
  default     = 2
}

variable "instance_cpus" {
  description = "Number of CPUs per TFE instance."
  type        = number
  default     = 4
}

variable "instance_memory" {
  description = "Memory allocation per TFE instance."
  type        = string
  default     = "6GiB"
}

variable "instance_image" {
  description = "Multipass image for TFE instances."
  type        = string
  default     = "trixie"
}

module "tfe_app" {
  source = "../../shared/terraform/multipass-compute"

  ansible_group_name   = "tfe_app"
  instance_count       = var.instance_count
  instance_cpus        = var.instance_cpus
  instance_image       = var.instance_image
  instance_memory      = var.instance_memory
  instance_name_prefix = "tfe-app"
  instance_ssh_key     = file("~/.ssh/id_rsa.pub")
}

output "msg" {
  value = <<EOH
TFE app compute (${var.instance_count} node(s)) provisioned.

Nodes:
%{for i, ip in module.tfe_app.instance_ips~}
  - ${module.tfe_app.instance_names[i]}: ssh ${ip}
%{endfor~}
EOH
}

output "addresses" {
  description = "List of TFE app instance IP addresses."
  value       = module.tfe_app.instance_ips
}
