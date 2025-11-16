import boto3
import os

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])

def lambda_handler(event, context):
    items = table.scan().get("Items", [])
    return {
        "statusCode": 200,
        "body": str(items),
    }
