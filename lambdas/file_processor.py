import boto3
import json
import os
import uuid

dynamodb = boto3.resource("dynamodb")
sns = boto3.client("sns")

table = dynamodb.Table(os.environ["TABLE_NAME"])
topic = os.environ["SNS_TOPIC_ARN"]

def lambda_handler(event, context):
    record = event["Records"][0]
    key = record["s3"]["object"]["key"]

    item = {
        "id": str(uuid.uuid4()),
        "filename": key,
        "status": "processed"
    }

    table.put_item(Item=item)

    sns.publish(
        TopicArn=topic,
        Message=json.dumps(item)
    )

    return {"ok": True}
