resource "aws_sqs_queue" "event_dlq" {
  name = "${var.project_name}-dlq-${var.environment}"
}

resource "aws_sqs_queue" "event_queue" {
  name = "${var.project_name}-queue-${var.environment}"
  
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.event_dlq.arn
    maxReceiveCount     = 3
  })
}
