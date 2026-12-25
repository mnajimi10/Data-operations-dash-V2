module "network" {
  source = "../../modules/network"

  region            = var.region
  ssh_source_ranges = var.ssh_source_ranges
}

module "compute" {
  source = "../../modules/compute"

  zone      = var.zone
  subnet_id = module.network.subnet_id
}