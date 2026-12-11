# Production Deployment Guide

## Prerequisites

- AWS account with ECS permissions
- Docker Hub or ECR repository
- Domain name with SSL certificate

## Deployment Steps

### 1. Build Docker Images

```bash
docker-compose build
```

### 2. Push to Registry

```bash
docker tag ai-gateway:latest <account>.dkr.ecr.us-east-1.amazonaws.com/ai-gateway:latest
docker push <account>.dkr.ecr.us-east-1.amazonaws.com/ai-gateway:latest
```

### 3. Deploy to ECS

```bash
aws cloudformation deploy   --template-file infra.yaml   --stack-name ai-platform   --capabilities CAPABILITY_NAMED_IAM
```

### 4. Verify Deployment

```bash
make health
make metrics
```

## Rollback Procedure

```bash
aws ecs update-service   --cluster ai-platform   --service ai-gateway   --task-definition ai-gateway:previous
```
