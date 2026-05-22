resource "google_bigquery_dataset" "events_dataset" {
  dataset_id  = "event_driven_pipeline"
  description = "Dataset for the serverless pipeline"
  location    = var.region
}

resource "google_bigquery_table" "events" {
  dataset_id = google_bigquery_dataset.events_dataset.dataset_id
  table_id   = "raw_events"

  schema = <<EOF
[
  {
    "name": "data",
    "type": "STRING",
    "mode": "NULLABLE",
    "description": "The raw JSON payload from the API"
  },
  {
    "name": "message_id",
    "type": "STRING",
    "mode": "NULLABLE"
  },
  {
    "name": "publish_time",
    "type": "TIMESTAMP",
    "mode": "NULLABLE"
  }
]
EOF
}
