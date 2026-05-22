output "api_gateway_url" {
  description = "The URL of the API Gateway"
  value       = "https://${google_api_gateway_gateway.api_gw.default_hostname}/events"
}

output "bigquery_table" {
  description = "The BigQuery table where events are stored"
  value       = google_bigquery_table.events.table_id
}
