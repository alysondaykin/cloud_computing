
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project = "YOUR-GCP-PROJECT-ID"
  region  = "us-central1"
}

# Enable the Cloud Run API
resource "google_project_service" "run_api" {
  service            = "run.googleapis.com"
  disable_on_destroy = false
}

# Create the Cloud Run service
resource "google_cloud_run_v2_service" "dashboard" {
  name     = "student-performance-dashboard"
  location = "us-central1"

  template {
    containers {
      image = "us-docker.pkg.dev/cloudrun/container/hello"
    }
  }

  depends_on = [google_project_service.run_api]
}
