# Projet LocalStack Terraform

Ce projet déploie une infrastructure AWS simulée localement via **LocalStack**.  
Il inclut :

- S3 bucket pour stocker le code Lambda
- Lambda functions (`fileProcessor`, `statusAPI`, `heartbeat`)
- DynamoDB table (`my-table`)
- SNS topic et SQS queue avec abonnement
- API Gateway pour exposer un endpoint `/status`

---

## Prérequis

- [Terraform ≥ 1.4.0](https://www.terraform.io/downloads)
- [LocalStack](https://docs.localstack.cloud/get-started/)
- Python 3.10 (pour Lambda)
- `awslocal` (CLI simplifiée pour LocalStack) :  
```bash
pip install awscli-local
````

* Optionnel : un token LocalStack pour le dashboard Cloud : `LOCALSTACK_AUTH_TOKEN`

---

## Installation & déploiement

1. Cloner le projet :

```bash
git clone <repo_url>
cd <repo>
```

2. Initialiser Terraform :

```bash
terraform init
```

3. Vérifier le plan Terraform :

```bash
terraform plan
```

4. Appliquer l’infrastructure :

```bash
terraform apply -auto-approve
```

---

## Tester l’infrastructure

### Vérifier les services

**S3 :**

```bash
awslocal s3 ls
awslocal s3 ls s3://my-test-bucket
```

**DynamoDB :**

```bash
awslocal dynamodb list-tables
awslocal dynamodb put-item --table-name my-table --item '{"id": {"S": "1"}}'
awslocal dynamodb scan --table-name my-table
```

**SNS / SQS :**

```bash
awslocal sns list-topics
awslocal sns publish --topic-arn arn:aws:sns:us-east-1:000000000000:my-topic --message "Hello LocalStack"
awslocal sqs receive-message --queue-url http://localhost:4566/000000000000/my-queue
```

**Lambda :**

```bash
awslocal lambda list-functions
awslocal lambda invoke --function-name fileProcessor out.txt
cat out.txt
```

**API Gateway :**

```bash
awslocal apigateway get-rest-apis
curl http://localhost:4566/restapis/{api_id}/status/_user_request_
```

---

## Variables

Tu peux paramétrer le projet via des fichiers `variables.tf` pour :

* Bucket S3
* Nom des fonctions Lambda
* Table DynamoDB
* Topic SNS / Queue SQS
* Endpoint LocalStack

---

## Nettoyage

Pour supprimer toutes les ressources créées :

```bash
terraform destroy -auto-approve
```

---

## Notes

* LocalStack simule l’API AWS localement.
* Les ressources créées localement ne sont pas visibles sur AWS réel, sauf si tu changes le provider pour AWS cloud.
* Vérifie que ton zip Lambda (`code.zip`) est présent dans le dossier projet.

```



awslocal dynamodb create-table \
    --table-name my-table \
    --attribute-definitions AttributeName=id,AttributeType=S \
    --key-schema AttributeName=id,KeyType=HASH \
    --billing-mode PAY_PER_REQUEST
