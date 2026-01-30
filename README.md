# PM Copilot

A PM co-pilot that promotes best practices for thinking through product opportunities.

## Table of Contents

- [What This Does](#what-this-does)
- [Setup Guide](#setup-guide-2-minutes)
- [Quick Start Examples](#quick-start-examples)
- [Overview](#overview)
- [Structure](#structure)
- [Usage](#usage)
- [Slash Commands](#slash-commands)
- [MCP Integrations](#mcp-integrations)
- [Troubleshooting](#troubleshooting)

## What This Does

- **Asks the right questions** before drafting (partners, scope, metrics)
- **Generates consistent briefs** following our templates exactly
- **Publishes to Notion** with inline databases preserved
- **Creates prototypes** matching Surecraft's visual design
- **Analyzes feature requests** to identify patterns and prioritization opportunities
- **Runs daily standups** via `/today` command across Shortcut, Notion, and briefs
- **Pulls partner requirements** from Stork for context when scoping features
- **Provides insurance domain expertise** automatically during brief creation
- **Surfaces competitive intel** on insurtech competitors, partners, and industry trends
- **Creates explainer videos** using Remotion for product marketing content
- **Configures insurance products** from filing documents with CLI orchestration

## Setup Guide (2 minutes)

### Quick Start

```bash
git clone [REPO_URL]
cd "PM Workflow"
./setup.sh
```

The setup script will:
- Install Claude Code (if needed)
- Create project folders
- Set up MCP config (optional)
- Walk you through authentication

### Manual Setup

If you prefer to set things up manually, see [MCP Integrations](#mcp-integrations) below.

### Start Working

```bash
cd "PM Workflow"
claude
```

Then just describe what you need:
- "Help me write a brief for [feature idea]"
- "Publish the multi-tenant API brief to Notion"
- "Create a prototype for the policy creation scenario"
- "Analyze feature requests" or "What should we prioritize?"

## Quick Start Examples

### Create a Brief
```
You: I need a brief for adding bulk policy export to Surecraft

Copilot: [Asks validation questions about partners, scope, metrics]

You: [Answer questions]

Copilot: [Generates draft following template, iterates with you]
```

### Publish to Notion
```
You: Publish the approved brief in briefs/bulk-policy-export.md to Notion
```

### Create a Prototype
```
You: Create a prototype for the bulk export scenario. Here's a screenshot of the current export UI...
```

### Analyze Feature Requests
```
You: Analyze feature requests

Copilot: [Queries the Feature Request database and produces analysis]
- Overview stats (total open, roadmapped %, unassigned %)
- High-impact items by domain
- Partner request volume
- Multi-partner requests (highest leverage)
- Unroadmapped high-impact opportunities
- Pod workload distribution
- Key findings and recommendations
```

### Daily Standup
```
You: /today

Copilot: [Queries Shortcut for your stories, Notion for feature requests, checks briefs folder]
- Stories in progress and backlog
- High-impact unroadmapped feature requests
- Brief status
- Suggested priorities for the day
```

### Pull Partner Requirements for Context
```
You: I'm scoping a new bulk export feature. What requirements has Jewelers Mutual
submitted that might be related?

Copilot: [Searches Stork for Jewelers Mutual items]
- Found 2 relevant requirements about data export
- [Shows details with use cases and attached specs]

You: Pull down the spec doc from that first one

Copilot: [Gets the attachment and summarizes key requirements]
- Export format: CSV and PDF
- Must include policy history...
```

### Create an Explainer Video
```
You: Create an explainer video for the agentic configuration feature

Copilot: [Sets up Remotion project in product-marketing/]
- Creates scene components for each concept
- Applies animation best practices (springs, easing)
- Generates video compositions with proper timing

You: Run npm run dev to preview

Copilot: [Starts Remotion studio for live preview and iteration]
```

### Configure a Product from Filings
```
You: Configure an AD&D product from these filing documents [attaches Master Rules PDF]

Copilot: [Asks clarification questions]
- Which shard/partner is this for?
- Which states should I configure?
- Do you have a prod reference config?

You: Chubb QA, Idaho only, here's the prod reference...

Copilot: [Extracts configuration outline, generates JSON, applies via CLI]
- Created 3 coverages (AD&D, AME, Critical Illness)
- Created 12 coverage levels
- Created 4 assessments
- 2 items flagged for review
```

## Overview

This repository contains Claude skills for creating product documentation:

1. **Product Management Skill** - Creates Product Briefs and User Scenarios following organizational templates
2. **Notion Brief Publish Skill** - Publishes approved briefs to Notion with inline databases
3. **Surecraft Prototypes Skill** - Generates HTML/CSS prototypes matching Surecraft's visual design
4. **Insurance Product Expert Skill** - Provides domain expertise automatically during insurance feature work
5. **Feature Request Analyzer Skill** - Analyzes the Feature Request dashboard for patterns and prioritization
6. **Competitive Analyzer Skill** - Surfaces competitor, partner, and industry news
7. **Remotion Best Practices Skill** - Creates explainer videos and product marketing content in React
8. **Agentic Product Definition Skill** - Generates and applies product configurations from insurance filings

## Structure

```
.claude/
├── commands/
│   └── today.md                         # Daily standup command
└── skills/
    ├── product-management-skill/        # Brief and scenario creation
    ├── notion-brief-publish-skill/      # Notion publication workflow
    ├── surecraft-prototypes-skill/      # UI prototype generation
    ├── insurance-product-expert-skill/  # Domain expertise (auto-activates)
    ├── feature-request-analyzer-skill/  # Backlog analysis and prioritization
    ├── competitive-analyzer-skill/      # Competitor and market intelligence
    ├── remotion-best-practices/         # Video creation with Remotion
    └── agentic-product-definition-skill/ # Product config from filings + CLI

briefs/                              # Approved product briefs
prototypes/                          # Generated prototypes
product-marketing/                   # Remotion video projects (explainer videos, demos)
```

## Usage

### Creating a Product Brief

1. Describe the feature or problem you want to address
2. Answer validation questions (partners, scope, metrics)
3. Iterate on the draft
4. Approved briefs are saved to `briefs/`

### Publishing to Notion

1. Start with an approved brief from `briefs/`
2. The skill duplicates the Grapefruit template (preserves inline databases)
3. Updates content sections and properties
4. Populates User Scenarios and Deliverables Tracker databases

### Creating Prototypes

1. Start with an approved brief from `briefs/`
2. Provide reference screenshots of existing Surecraft UI
3. Specify which scenarios to prototype
4. Prototypes are saved to `prototypes/[brief-name]/`

### Analyzing Feature Requests

1. Say "Analyze feature requests" or "What should we prioritize?"
2. The skill queries the Grapefruit Feature Request database
3. Produces standard analyses:
   - Overview stats (total open, roadmapped %, unassigned %)
   - High-impact by domain
   - Partner request volume
   - Multi-partner requests (highest leverage)
   - Unroadmapped high-impact opportunities
   - Pod workload distribution
4. Can drill into specific domains, partners, or pods on request

### Insurance Domain Guidance

The Insurance Product Expert skill activates automatically when working on insurance-related features. It will:
- Ask proactive challenge questions ("Have you considered claims interaction?")
- Recognize insurance patterns ("This sounds like a rescission, not a cancellation")
- Spawn research agents for complex domain questions

No explicit invocation needed—just work on insurance features and domain expertise appears.

### Creating Explainer Videos

1. Describe the concept you want to explain (feature, workflow, architecture)
2. The skill sets up a Remotion project in `product-marketing/`
3. Creates scene components with proper animations and timing
4. Run `npm run dev` in the project folder to preview in Remotion Studio
5. Iterate on scenes, timing, and visual design
6. Render final MP4 with `npx remotion render`

The Remotion skill applies best practices for:
- Animation curves (springs, easing functions)
- Scene transitions and sequencing
- Text animations and typography
- Activity feeds and progress indicators
- Dark theme UI patterns

### Configuring Products from Filings

1. Provide filing documents (Master Rules, rate sheets, underwriting guidelines)
2. Answer clarification questions (shard, states, prod reference)
3. The skill extracts a 10-section configuration outline
4. Maps the outline to Surecraft Product Configuration JSON
5. Applies configuration via `product-configuration-cli`
6. Reviews flagged items with you before finalizing

The skill includes vertical-specific domain knowledge for:
- Accident & Health (AD&D, AME, Critical Illness)
- Personal Inland Marine (Jewelry, Blanket Coverage)

For new LOBs, it generates a skeleton vertical doc and iterates with stakeholder review.

## Slash Commands

### /onboard - Get Started

Run this first to set up your profile:
```
You: /onboard
```

Collects your name, role, pod, Shortcut username, and domains. This info personalizes `/today` and other commands to show what's relevant to you.

### /today - Daily Standup

Aggregates your work across all PM data sources:
- **Shortcut**: Your assigned stories, grouped by workflow state
- **Notion**: High-impact unroadmapped feature requests
- **Briefs**: Status of briefs in `briefs/` folder
- **Competitive Intel**: Recent news on competitors, partners, and industry
- **Synthesis**: Suggested priorities for the day

Just type `/today` to get your morning summary.

## MCP Integrations

This workflow uses the following MCP servers:

### Notion
Create and manage product briefs in Grapefruit Projects database.

```json
"notion": {
  "command": "npx",
  "args": ["-y", "@notionhq/notion-mcp-server"],
  "oauth": "notion"
}
```

Authenticate via OAuth when prompted.

### Shortcut
Link stories and epics to briefs.

```json
"shortcut": {
  "command": "npx",
  "args": ["-y", "@anthropic/shortcut-mcp-server"],
  "env": {
    "SHORTCUT_API_TOKEN": "YOUR_SHORTCUT_TOKEN"
  }
}
```

Get your token at: Shortcut Settings → API Tokens

### Canary Design System
Access components and scaffolds for prototypes.

```json
"canary": {
  "command": "npx",
  "args": ["-y", "@anthropic/canary-mcp-server"]
}
```

### Stork (Sure Programs)
Partner relationship management for support tickets and product requirements.

```json
"stork": {
  "command": "npx",
  "args": ["-y", "@anthropic/stork-mcp-server"],
  "env": {
    "STORK_API_TOKEN": "YOUR_STORK_TOKEN"
  }
}
```

**Available tools:**
- `search` - Search tickets, items, and comments with filters
- `list_resources` - Browse recent tickets or items
- `get_ticket_context` - Full ticket details with comments and attachments
- `get_item_context` - Full product requirement details
- `get_recent_activity` - Activity grouped by organization or milestone
- `list_organizations` - All organizations with programs and milestones

## Troubleshooting

### "MCP server not connected"
- Check your config file path is correct
- Restart Claude Code after editing config
- Run `claude mcp` to see connected servers

### Notion authentication fails
- The Notion MCP uses OAuth - follow the browser prompts
- Make sure you have access to the Grapefruit workspace

### Briefs not saving
- Ensure you're running Claude Code from the repo directory
- Check that `briefs/` folder exists

### Output doesn't match templates
- The skills should load automatically from `.claude/skills/`
- Try explicitly asking: "Use the product management skill to..."