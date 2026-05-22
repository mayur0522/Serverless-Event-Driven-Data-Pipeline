import json
import boto3
import os
import uuid
import logging
from datetime import datetime

# Initialize logger
logger = logging.getLogger()
logger.setLevel(logging.INFO)

# Initialize DynamoDB resource
dynamodb = boto3.resource('dynamodb')
table_name = os.environ.get('DYNAMODB_TABLE')
table = dynamodb.Table(table_name)

def lambda_handler(event, context):
    logger.info(f"Received event: {json.dumps(event)}")
    
    try:
        # Loop through messages in the SQS batch
        for record in event['Records']:
            # The body is what API Gateway passed via the integration
            body = record['body']
            logger.info(f"Message Body: {body}")
            
            # Since API gateway passes raw string, load it as JSON
            try:
                payload = json.loads(body)
            except json.JSONDecodeError:
                # If it's not valid JSON, treat as string or handle error
                payload = {"raw_data": body}
            
            # Create the item to store in DynamoDB
            item = {
                'event_id': str(uuid.uuid4()),
                'timestamp': datetime.utcnow().isoformat(),
                'payload': payload,
                'message_id': record['messageId']
            }
            
            # Put item in DynamoDB
            table.put_item(Item=item)
            logger.info(f"Successfully inserted item {item['event_id']} into DynamoDB")
            
        return {
            'statusCode': 200,
            'body': json.dumps('Successfully processed SQS batch.')
        }
        
    except Exception as e:
        logger.error(f"Error processing records: {str(e)}")
        # Raise exception to ensure SQS doesn't delete the message and it goes to DLQ
        raise e
