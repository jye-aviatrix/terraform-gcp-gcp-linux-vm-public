data "http" "myip" {
  url = "https://ifconfig.me/ip"
}

data "google_compute_subnetwork" "this" {
  self_link = local.subnetwork_selflink
}