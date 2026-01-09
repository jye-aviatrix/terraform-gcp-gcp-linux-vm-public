variable "project" {
  type        = string
  description = "The ID of the project in which the resource belongs"
}

variable "zone" {
  type        = string
  description = "The zone that the machine should be created in. "
}

variable "vm_name" {
  type        = string
  description = "Provide name of the VM. The VM name will be added to tags by default"
}

variable "size" {
  type        = string
  description = "Provide size of the VM"
  default     = "n1-standard-1"
}

variable "subnetwork_name" {
  type        = string
  description = "The name of the subnetwork to attach this interface to"
}

variable "iap_address" {
  type        = string
  description = "GCP Identity-Aware Proxy (IAP), using this address to allow GCP console SSH access"
  default     = "35.235.240.0/20"
  # https://docs.cloud.google.com/iap/docs/using-tcp-forwarding
}

variable "internal_address_ranges" {
  type        = list(string)
  description = "Provide list of CIDR address to be considered as internal address"
  default     = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"]
}

variable "vm_network_tag_name" {
  type = string
  description = "Provide the name of network tag to be applied to the VM"
  default = "gcp-test-allow-ssh-and-internal"
}