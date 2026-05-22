data "google_project" "project" {}

resource "google_pubsub_topic" "events_topic" {
  name = "${var.project_name}-events-topic"
}

# The BigQuery Subscription - This is the "Zero-Compute" magic!
resource "google_pubsub_subscription" "events_bq_sub" {
  name  = "${var.project_name}-events-bq-sub"
  topic = google_pubsub_topic.events_topic.name

  bigquery_config {
    table            = "${var.project_id}:${google_bigquery_table.events.dataset_id}.${google_bigquery_table.events.table_id}"
    use_topic_schema = false
    write_metadata   = true # Automatically writes subscription_name, message_id, publish_time, etc.
  }

  depends_on = [
    google_project_iam_member.pubsub_bq_sa
  ]
}

# Grant Pub/Sub Service Account permission to write to BigQuery
resource "google_project_iam_member" "pubsub_bq_sa" {
  project = var.project_id
  role    = "roles/bigquery.dataEditor"
  member  = "serviceAccount:service-${data.google_project.project.number}@gcp-sa-pubsub.iam.gserviceaccount.com"
}
