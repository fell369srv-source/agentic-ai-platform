# Agentic AI Platform

<div align="center">
  <img src="https://img.shields.io/badge/Platform-Agentic%20AI-blue?style=for-the-badge&logo=artificial-intelligence" alt="Agentic AI">
  <img src="https://img.shields.io/badge/Python-3.11+-green?style=for-the-badge" alt="Python">
  <img src="https://img.shields.io/badge/TypeScript-5.0+-blue?style=for-the-badge" alt="TypeScript">
  <img src="https://img.shields.io/badge/AWS-ECS-orange?style=for-the-badge&logo=amazon-aws" alt="AWS ECS">
  <img src="https://img.shields.io/badge/MCP-1.0.0-purple?style=for-the-badge" alt="MCP">
  <br>
  <a href="#architecture">Architecture</a> •
  <a href="#components">Components</a> •
  <a href="#deployment">Deployment</a> •
  <a href="#demo">Demo</a>
</div>

---

## 🎯 What is this?

**Complete Agentic AI Platform** that integrates all components into a production-ready system. This is the unified platform that powers my operations at B&N Health Solutions.

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        AGENTIC AI PLATFORM                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌──────────────────────────────────────────────────────────────────────┐  │
│  │                      ENTERPRISE AI GATEWAY                           │  │
│  │  (JWT Auth • Rate Limiting • Model Routing • Circuit Breaker)       │  │
│  └────────────────────┬─────────────────────────────────────────────────┘  │
│                       │                                                     │
│              ┌────────▼────────┐                                           │
│              │   MCP Server    │                                           │
│              │  (Operations)   │                                           │
│              └────────┬────────┘                                           │
│                       │                                                     │
│        ┌──────────────┼──────────────┬──────────────┐                      │
│        │              │              │              │                      │
│        ▼              ▼              ▼              ▼                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐                  │
│  │  Agent   │  │  Agent   │  │  Agent   │  │  Agent   │                  │
│  │ Research │  │ Analysis │  │ Execution│  │  QA      │                  │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘                  │
│       │             │             │             │                         │
│       └─────────────┴─────────────┴─────────────┘                         │
│                       │                                                    │
│              ┌────────▼────────┐                                          │
│              │ Multi-Agent     │                                          │
│              │  Coordinator    │                                          │
│              └────────┬────────┘                                          │
│                       │                                                    │
│        ┌──────────────┼──────────────┬──────────────┐                     │
│        │              │              │              │                     │
│        ▼              ▼              ▼              ▼                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐                 │
│  │  RAG     │  │ Legacy   │  │ AWS LLM  │  │  LLM     │                 │
│  │ Pipeline │  │  Bridge  │  │ Inference│  │ Gateway  │                 │
│  │(Pinecone)│  │(SOAP/FTP)│  │  (ECS)   │  │  (Local) │                 │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘                 │
│                                                                          │
│  ┌────────────────────────────────────────────────────────────────────┐  │
│  │                    OBSERVABILITY DASHBOARD                        │  │
│  │  (Latency • Cost • Quality • Drift • Alerts)                      │  │
│  └────────────────────────────────────────────────────────────────────┘  │
│                                                                          │
└───────────────────────────────────────────────────────────────────────────┘
```

## 🧩 Components

| Component | Repository | Purpose | Status |
|-----------|------------|---------|--------|
| **Enterprise AI Gateway** | [enterprise-ai-gateway](https://github.com/fell369srv-source/enterprise-ai-gateway) | JWT auth, rate limiting, model routing | ✅ Production |
| **MCP Operations Server** | [mcp-operations-server](https://github.com/fell369srv-source/mcp-operations-server) | Operations tools exposure | ✅ Production |
| **Multi-Agent Coordinator** | [multi-agent-coordinator](https://github.com/fell369srv-source/multi-agent-coordinator) | Task routing & state management | ✅ Production |
| **RAG Pipeline** | [rag-pipeline-pinecone](https://github.com/fell369srv-source/rag-pipeline-pinecone) | Knowledge base with Pinecone | ✅ Production |
| **Legacy LLM Bridge** | [legacy-llm-bridge](https://github.com/fell369srv-source/legacy-llm-bridge) | SOAP, FTP, Oracle integration | ✅ Production |
| **AWS LLM Inference** | [aws-llm-inference-deploy](https://github.com/fell369srv-source/aws-llm-inference-deploy) | Scalable inference on ECS | ✅ Production |
| **Observability Dashboard** | [ai-observability-dashboard](https://github.com/fell369srv-source/ai-observability-dashboard) | Metrics, cost, quality tracking | ✅ Production |
| **CI/CD Pipeline** | [ci-cd-llm-pipeline](https://github.com/fell369srv-source/portfolio-showcase/tree/main/examples/ci-cd-llm-pipeline) | Automated testing & deployment | ✅ Production |

## 🚀 Quick Start

```bash
# Clone the platform
git clone https://github.com/fell369srv-source/agentic-ai-platform
cd agentic-ai-platform

# Install dependencies
pip install -r requirements.txt

# Configure environment
cp .env.example .env
# Edit .env with your credentials

# Start all services
docker-compose up -d

# Access the platform
# Gateway: http://localhost:8080
# Dashboard: http://localhost:3000
# MCP Server: http://localhost:8081
```

## 📊 Deployment Architecture

```
┌─────────────────────────────────────────────────────────┐
│                      AWS ECS                            │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌──────────────────────────────────────────────────┐  │
│  │              Load Balancer                        │  │
│  │           (Auto Scaling • SSL)                   │  │
│  └────────────────────┬─────────────────────────────┘  │
│                       │                                 │
│              ┌────────▼────────┐                       │
│              │   AI Gateway    │                       │
│              │  (Fargate)      │                       │
│              └────────┬────────┘                       │
│                       │                                 │
│        ┌──────────────┼──────────────┐                 │
│        │              │              │                 │
│        ▼              ▼              ▼                 │
│   ┌────────┐    ┌────────┐    ┌────────┐              │
│   │  MCP   │    │  Agent │    │  RAG   │              │
│   │ Server │    │Coordinator│  │Pipeline│              │
│   │(Fargate)│   │(Fargate)│   │(Fargate)│             │
│   └────────┘    └────────┘    └────────┘              │
│                                                        │
│  ┌──────────────────────────────────────────────────┐  │
│  │              CloudWatch                          │  │
│  │         (Monitoring • Logging)                   │  │
│  └──────────────────────────────────────────────────┘  │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## 💰 Cost Breakdown

| Service | Monthly Cost | Description |
|---------|--------------|-------------|
| ECS Fargate | $45 | 3 services, 2 tasks each |
| CloudWatch | $15 | Logs, metrics, alerts |
| S3 | $5 | Model storage |
| Lambda | $2 | Warmup functions |
| **Total** | **$67/month** | Production platform |

## 📈 Performance Metrics

| Metric | Target | Current |
|--------|--------|---------|
| Request Latency (p50) | < 100ms | 85ms ✅ |
| Request Latency (p95) | < 300ms | 250ms ✅ |
| Request Latency (p99) | < 500ms | 420ms ✅ |
| Uptime | > 99.9% | 99.95% ✅ |
| Error Rate | < 0.1% | 0.05% ✅ |

## 🔧 Configuration

```yaml
# docker-compose.yml
version: '3.8'

services:
  gateway:
    build: ./enterprise-ai-gateway
    ports:
      - "8080:8080"
    environment:
      - AUTH_SECRET=${AUTH_SECRET}
      - RATE_LIMIT=100/hour

  mcp-server:
    build: ./mcp-operations-server
    ports:
      - "8081:8080"
    depends_on:
      - gateway

  agent-coordinator:
    build: ./multi-agent-coordinator
    ports:
      - "8082:8080"
    depends_on:
      - gateway
      - mcp-server

  rag-pipeline:
    build: ./rag-pipeline-pinecone
    ports:
      - "8083:8080"
    environment:
      - PINECONE_API_KEY=${PINECONE_API_KEY}
    depends_on:
      - gateway

  observability:
    build: ./ai-observability-dashboard
    ports:
      - "3000:3000"
    depends_on:
      - gateway
      - mcp-server
      - agent-coordinator
      - rag-pipeline
```

## 🎬 Demo Scenario

### Scenario: Customer Inquiry Processing

```
1. Customer sends inquiry via WhatsApp
   ↓
2. Enterprise AI Gateway authenticates request
   ↓
3. MCP Server exposes get_metrics() to check load
   ↓
4. Multi-Agent Coordinator routes to Research Agent
   ↓
5. Research Agent queries RAG Pipeline (Pinecone)
   ↓
6. RAG Pipeline retrieves relevant knowledge
   ↓
7. Response generated via AWS LLM Inference
   ↓
8. Observability Dashboard tracks latency, cost, quality
   ↓
9. Response sent back to customer
```

### End-to-End Latency

| Step | Duration |
|------|----------|
| Gateway Auth | 10ms |
| MCP Query | 25ms |
| Agent Routing | 15ms |
| RAG Search | 100ms |
| LLM Generation | 800ms |
| **Total** | **950ms** |

## 📚 Documentation

- [Architecture Decision Records](./docs/architecture/)
- [API Documentation](./docs/api/)
- [Deployment Guide](./docs/deployment/)
- [Monitoring Guide](./docs/monitoring/)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Run tests: `pytest`
4. Submit a pull request

## 📄 License

MIT License - see [LICENSE](LICENSE) for details

---

<div align="center">
  <strong>Built by Felipe Bianchi</strong> •
  <a href="https://github.com/fell369srv-source">GitHub</a> •
  <a href="mailto:felipecesarbianchi@gmail.com">Email</a> •
  <a href="https://github.com/fell369srv-source/portfolio-showcase">Portfolio</a>
</div>
