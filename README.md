# Serverless Event-Driven Data Pipeline

An enterprise-grade, fully serverless data ingestion pipeline built using 100% Infrastructure as Code (Terraform). 

**🌟 Portfolio Highlight:** This repository contains implementations for **both AWS and GCP**, demonstrating cross-cloud architecture patterns!

## 🏗️ The Architecture (Zero-Compute Pattern)
This project demonstrates an **Event-Driven Architecture** combined with **API Intelligence**. 
It is designed to ingest massive amounts of telemetry data (e.g., e-commerce clicks, IoT metrics) with zero dropped events and no server management.

* **The Zero-Compute Pattern:** Both implementations bypass traditional compute layers (like EC2 or GKE) entirely for ingestion. API Gateways integrate *directly* with the Message Brokers, ensuring 100% availability during massive traffic spikes.

### ☁️ AWS Implementation (`aws/terraform`)
1. **AWS API Gateway**: Receives HTTP POST payloads and integrates directly with SQS.
2. **Amazon SQS**: Queues the incoming events for asynchronous processing, including a Dead Letter Queue (DLQ).
3. **AWS Lambda**: Triggered automatically by the SQS queue to process the raw payload.
4. **Amazon DynamoDB**: NoSQL database that persists the processed events.

### ☁️ GCP Implementation (`gcp/terraform`)
1. **GCP API Gateway**: Configured via OpenAPI spec to route POST requests directly to the Pub/Sub REST API.
2. **Cloud Pub/Sub**: The global messaging bus that ingests the events.
3. **BigQuery (Data Warehouse)**: A native Pub/Sub subscription streams data *directly* into a BigQuery table—completely bypassing Cloud Functions for a true zero-compute ELT pipeline.

## 🛠️ Technologies & Skills Demonstrated
* **Cloud Providers**: AWS & Google Cloud Platform (GCP)
* **Infrastructure as Code (IaC)**: Terraform (HCL)
* **Messaging**: Amazon SQS, Google Cloud Pub/Sub
* **Databases**: Amazon DynamoDB, Google BigQuery
* **Security**: IAM Roles, Service Accounts, Least-Privilege Policies

## 🚀 How to Deploy

Ensure you have [Terraform](https://developer.hashicorp.com/terraform/downloads) installed.

### Option 1: Deploy AWS
1. Navigate to the AWS directory: `cd aws/terraform`
2. Initialize and deploy:
   ```bash
   terraform init
   terraform apply -auto-approve
   ```

### Option 2: Deploy GCP
1. Ensure you are authenticated with `gcloud auth application-default login`
2. Navigate to the GCP directory: `cd gcp/terraform`
3. Initialize and deploy (Provide your GCP Project ID):
   ```bash
   terraform init
   terraform apply -var="project_id=YOUR_GCP_PROJECT_ID" -auto-approve
   ```

## 🧪 Testing the Pipeline

Once deployed, Terraform will output your `api_gateway_url`. You can test the ingestion by sending a cURL request:

```bash
curl -X POST <YOUR_API_GATEWAY_URL> \
     -H "Content-Type: application/json" \
     -d '{"user_id": "123", "action": "add_to_cart", "item": "laptop"}'
```

You should receive a `200 OK` response instantly, and the data will appear in either DynamoDB or BigQuery within seconds!
