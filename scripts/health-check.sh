#!/bin/bash

set -e

echo "🏥 Running health checks..."

# Check gateway
echo "Checking gateway..."
curl -f http://localhost:8080/health || exit 1

# Check MCP server
echo "Checking MCP server..."
curl -f http://localhost:8081/health || exit 1

# Check agent coordinator
echo "Checking agent coordinator..."
curl -f http://localhost:8082/health || exit 1

# Check RAG pipeline
echo "Checking RAG pipeline..."
curl -f http://localhost:8083/health || exit 1

# Check observability
echo "Checking observability..."
curl -f http://localhost:3000/health || exit 1

echo "✅ All services healthy!"
