locals {
  region = substr(var.zone, 0, length(var.zone) - 2)
  public_ip_name = "${var.vm_name}-static-ip"
  egress_ip = data.http.myip.response_body
  subnetwork_selflink = "https://www.googleapis.com/compute/v1/projects/${var.project}/regions/${local.region}/subnetworks/${var.subnetwork_name}"
}
