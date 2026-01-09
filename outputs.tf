output "private_ip" {
  value = google_compute_instance.this.network_interface[0].network_ip
}

output "public_ip" {
  value = google_compute_address.this.address
}

output "vm_name" {
  value = var.vm_name
}