resource "google_compute_firewall" "f" {
  source_ranges = ["0.0.0.0/0"]
  allow {
    protocol = "tcp"
    ports    = ["3389"]
  }
}
resource "google_storage_bucket_iam_member" "m" {
  member = "allUsers"
}
resource "google_sql_database_instance" "db" {
  settings {
    ip_configuration {
      authorized_networks {
        value = "0.0.0.0/0"
      }
    }
  }
}
resource "google_project_iam_member" "owner" {
  role   = "roles/owner"
  member = "group:ops@example.com"
}
resource "google_project_iam_member" "viewer" {
  role   = "roles/viewer"
  member = "group:ops@example.com"
}
