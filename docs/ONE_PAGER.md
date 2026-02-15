# PM Copilot

**A co-pilot that enforces best practices for product thinking**

## The Problem

- Briefs are inconsistent across PMs
- Time wasted on formatting instead of strategy
- Missing validation questions lead to rework
- New PMs don't know our templates and standards

## The Solution

PM Copilot is a Claude-powered workflow that:

| Before | After |
|--------|-------|
| Blank page anxiety | Guided validation questions |
| Inconsistent formats | Templates enforced automatically |
| Manual Notion formatting | One-command publish with databases |
| "What should a brief include?" | Institutional knowledge built-in |

## How It Works

```
You: "I need a brief for bulk policy export"

Copilot: "Before I draft, let me ask:
         - Which partners need this?
         - What's the scope (API-only vs UI)?
         - Are there hard metrics?"

You: [Answer questions]

Copilot: [Generates brief following our exact template]

You: "Publish to Notion"

Copilot: [Creates page with inline databases, properties set]
```

## Capabilities

| Capability | What it does | Integration |
|------------|--------------|-------------|
| **Product Briefs** | Full briefs with scenarios and ACs | — |
| **Notion Publishing** | Publishes with inline databases preserved | Notion MCP |
| **Shortcut Linking** | Links briefs to stories/epics | Shortcut MCP |
| **Prototypes** | HTML/CSS mockups matching Surecraft design | Canary MCP |
| **Insurance Expert** | Domain expertise for requirements validation | — |
| **Feature Request Analyzer** | Backlog analysis and prioritization insights | Notion MCP |

## Integrations

- **Notion** - Publish briefs, analyze Feature Request backlog
- **Shortcut** - Pull story context, link briefs to epics
- **Canary** - Access CDL components for prototypes

## Setup

5 minutes. Install Claude Code, clone repo, connect integrations.

## What This Isn't

- Not a replacement for PM judgment
- Won't fabricate partners or metrics
- Asks questions, doesn't assume
