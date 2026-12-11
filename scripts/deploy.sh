#!/bin/bash

set -e

echo "🚀 Deploying Agentic AI Platform..."

# Build images
echo "📦 Building Docker images..."
docker-compose build

# Tag images
echo "🏷️  Tagging images..."
VERSION=$(git rev-parse --short HEAD)
docker tag ai-gateway:latest ai-gateway:$VERSION
docker tag mcp-server:latest mcp-server:$VERSION
docker tag agent-coordinator:latest agent-coordinator:$VERSION

# Push to registry
echo "📤 Pushing to registry..."
docker push ai-gateway:$VERSION
docker push mcp-server:$VERSION
docker push agent-coordinator:$VERSION

# Deploy to ECS
echo "🎯 Deploying to ECS..."
aws ecs update-service   --cluster ai-platform   --service ai-gateway   --force-new-deployment

echo "✅ Deployment complete!"
echo "📊 Monitor at: https://us-east-1.console.aws.amazon.com/cloudwatch"
