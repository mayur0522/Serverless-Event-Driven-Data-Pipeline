output "api_gateway_url" {
  description = "The URL to send POST requests to"
  value       = "${aws_api_gateway_stage.prod_stage.invoke_url}/events"
}

output "sqs_queue_url" {
  description = "The SQS queue URL"
  value       = aws_sqs_queue.event_queue.url
}
