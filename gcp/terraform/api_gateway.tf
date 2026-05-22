# Service account for API Gateway to publish to Pub/Sub
resource "google_service_account" "apigw_sa" {
  account_id   = "apigw-pubsub-publisher"
  display_name = "API Gateway Pub/Sub Publisher"
}

resource "google_project_iam_member" "apigw_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.apigw_sa.email}"
}

# Define the API
resource "google_api_gateway_api" "events_api" {
  provider     = google-beta
  api_id       = "${var.project_name}-api"
  display_name = "Events Ingestion API"
}

# API Config using the OpenAPI spec
resource "google_api_gateway_api_config" "api_config" {
  provider      = google-beta
  api           = google_api_gateway_api.events_api.api_id
  api_config_id = "${var.project_name}-config"

  openapi_documents {
    document {
      path     = "openapi.yaml"
      contents = base64encode(templatefile("${path.module}/openapi.yaml", {
        project_id = var.project_id,
        topic_name = google_pubsub_topic.events_topic.name
      }))
    }
  }

  gateway_config {
    backend_config {
      google_service_account = google_service_account.apigw_sa.email
    }
  }
}

# The actual Gateway deployment
resource "google_api_gateway_gateway" "api_gw" {
  provider   = google-beta
  api_config = google_api_gateway_api_config.api_config.id
  gateway_id = "${var.project_name}-gw"
  region     = var.region
}
