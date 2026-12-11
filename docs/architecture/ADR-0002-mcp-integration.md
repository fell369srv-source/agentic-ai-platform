# ADR-0002: MCP Integration

## Status

Accepted

## Context

We need to expose operations tools to AI agents in a standardized way.

## Decision

Use Model Context Protocol (MCP) for tool exposure:
- `get_metrics()` - Returns KPIs
- `rank_actions()` - Ranks tasks
- `confirm_action()` - Gate for irreversible actions
- `write_daily_reading()` - LLM-generated summary

## Consequences

### Positive
- Standardized interface
- Type-safe tool definitions
- Easy to extend

### Negative
- New protocol to learn
- Additional dependency
