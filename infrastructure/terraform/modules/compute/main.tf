resource "google_compute_instance" "main" {
  name         = "dataops-vm-dev"
  machine_type = "e2-small"
  zone         = var.zone

  tags = [
    "dataops-web",
    "dataops-ssh"
  ]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 20
      type  = "pd-standard"
    }
  }

  network_interface {
    subnetwork = var.subnet_id

    access_config {}
  }

  labels = {
    environment = "dev"
    application = "dataops-platform"
  }
}