resource "google_container_cluster" "this" {
  #checkov:skip=CKV_GCP_12: Autopilot Dataplane V2 always enforces Kubernetes NetworkPolicy.
  #checkov:skip=CKV_GCP_20: IP endpoints are disabled. Access to the DNS endpoint uses IAM and Kubernetes RBAC.
  #checkov:skip=CKV_GCP_61: Autopilot enables intranode visibility; the network module configures subnet flow logs.
  #checkov:skip=CKV_GCP_65: Sandbox users use explicit Kubernetes RBAC. Google Groups for GKE requires a separately managed domain group.
  #checkov:skip=CKV_GCP_66: Binary Authorization is a separate deployment policy for signed releases. The sandbox uses a reviewed Helm chart.
  #checkov:skip=CKV_GCP_69: GKE Autopilot always uses Workload Identity Federation and its metadata server.
  project             = var.project_id
  location            = var.region
  name                = var.name
  enable_autopilot    = true
  deletion_protection = true
  network             = var.network_id
  subnetwork          = var.subnet_id

  resource_labels = {
    managed-by = "terraform"
  }

  master_auth {
    client_certificate_config {
      issue_client_certificate = false
    }
  }

  cluster_autoscaling {
    auto_provisioning_defaults {
      service_account = var.node_service_account
    }
  }

  release_channel {
    channel = "REGULAR"
  }

  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_range
    services_secondary_range_name = var.services_range
  }

  private_cluster_config {
    enable_private_nodes = true
  }

  control_plane_endpoints_config {
    dns_endpoint_config {
      allow_external_traffic = true
    }
    ip_endpoints_config {
      enabled = false
    }
  }
}
