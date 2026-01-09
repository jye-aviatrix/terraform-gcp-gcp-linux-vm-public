resource "google_compute_address" "this" {
  name   = local.public_ip_name
  region = local.region
}


resource "google_compute_instance" "this" {
  name         = var.vm_name
  machine_type = var.size
  zone         = var.zone


  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }


  network_interface {
    subnetwork = local.subnetwork_selflink

    access_config {
      nat_ip = google_compute_address.this.address
    }
  }

  tags = [var.vm_network_tag_name]
  lifecycle {
    ignore_changes = [ metadata.ssh-keys ]
  }
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.vm_name}-allow-ssh"
  network = data.google_compute_subnetwork.this.network

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [data.http.myip.response_body,var.iap_address]
  target_tags   = [var.vm_network_tag_name]
}


resource "google_compute_firewall" "allow_internal_traffic" {
  name    = "${var.vm_name}-allow-internal-traffic"
  network = data.google_compute_subnetwork.this.network

  allow {
    protocol = "all"
  }

  source_ranges = var.internal_address_ranges
  target_tags   = [var.vm_network_tag_name]
}
