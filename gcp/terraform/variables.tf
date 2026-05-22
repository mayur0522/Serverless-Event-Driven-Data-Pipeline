variable "project_id" {
  description = "The GCP Project ID"
  type        = string
}

variable "region" {
  description = "The GCP Region"
  type        = string
  default     = "us-central1"
}

variable "project_name" {
  description = "The project name prefix"
  type        = string
  default     = "serverless-pipeline"
}
