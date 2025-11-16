# Fiche de Notes : LocalStack + Terraform + Python + AWS Local

## 1️⃣ Prérequis

* **Python 3** (recommandé ≥ 3.10)
* **pip** pour installer les dépendances
* **Docker** et **Docker Compose**
* **Terraform** ≥ 1.4.0
* **LocalStack CLI (awslocal)**

---

## 2️⃣ Installation des outils

### Python / Pip

```bash
python3 --version
pip3 --version
```

### Installer awscli-local et localstack-client

```bash
pip3 install awscli-local localstack-client
```

* `awslocal` = version locale d’`awscli` pour interagir avec LocalStack
* `localstack` = CLI pour démarrer LocalStack

---

## 3️⃣ Docker Compose pour LocalStack

Exemple `docker-compose.yml` :

```yaml
version: '3.8'

services:
  localstack:
    image: localstack/localstack:1.4
    container_name: localstack_main
    ports:
      - "4566:4566"   # endpoint principal
      - "4571:4571"   # dashboard
    environment:
      - SERVICES=s3,dynamodb,sqs,sns,lambda,apigateway,iam,cloudwatch
      - DEBUG=1
      - DATA_DIR=/var/lib/localstack  # persistance
    volumes:
      - ./localstack_data:/var/lib/localstack
```

Démarrer LocalStack :

```bash
docker-compose up -d
```

---

## 4️⃣ Configurer Terraform avec LocalStack

* Fichier `provider.tf` :

```hcl
provider "aws" {
  region                     = "us-east-1"
  access_key                 = "test"
  secret_key                 = "test"
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_requesting_account_id  = true

  endpoints {
    s3       = "http://localhost:4566"
    dynamodb = "http://localhost:4566"
    sns      = "http://localhost:4566"
    sqs      = "http://localhost:4566"
    lambda   = "http://localhost:4566"
    apigateway = "http://localhost:4566"
    iam       = "http://localhost:4566"
  }
}
```

---

## 5️⃣ Commandes utiles `awslocal`

### S3

```bash
awslocal s3 ls                # lister les buckets
awslocal s3 mb s3://mon-bucket # créer un bucket
awslocal s3 cp fichier.txt s3://mon-bucket/
```

### DynamoDB

```bash
awslocal dynamodb list-tables
awslocal dynamodb create-table \
  --table-name my-table \
  --attribute-definitions AttributeName=id,AttributeType=S \
  --key-schema AttributeName=id,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST
awslocal dynamodb put-item --table-name my-table --item '{"id": {"S": "1"}}'
awslocal dynamodb get-item --table-name my-table --key '{"id": {"S": "1"}}'
```

### SNS / SQS

```bash
awslocal sns list-topics
awslocal sns create-topic --name my-topic

awslocal sqs list-queues
awslocal sqs create-queue --queue-name my-queue

awslocal sns subscribe --topic-arn arn:aws:sns:us-east-1:000000000000:my-topic \
                        --protocol sqs \
                        --notification-endpoint arn:aws:sqs:us-east-1:000000000000:my-queue
```

### Lambda

```bash
awslocal lambda list-functions
awslocal lambda invoke --function-name myLambda output.json
```

### API Gateway

```bash
awslocal apigateway get-rest-apis
```

---

## 6️⃣ Terraform commandes clés

```bash
terraform init -upgrade
terraform plan
terraform apply -auto-approve
terraform destroy -auto-approve
```

* **Astuce** : Toujours vérifier avec `awslocal` si les ressources sont réellement créées.

---

## 7️⃣ Variables d’environnement (optionnel)

```bash
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_REGION=us-east-1
```

* Permet de ne pas coder les clés dans Terraform.

---

## 8️⃣ Notes importantes

* LocalStack **perd ses ressources** si pas de volume Docker (`DATA_DIR`) ou redémarrage.
* `awslocal` = AWS CLI mais ciblant LocalStack.
* Toujours vérifier que le **endpoint** correspond à `localhost:4566`.

