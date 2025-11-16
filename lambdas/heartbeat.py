def lambda_handler(event, context):
    print("Heartbeat OK")
    return {"alive": True}
