# Release Announcement Skill

Automatically generate internal release announcements for Product Set Up features following Grapefruit Division's established format and tone.

## Quick Start

**To use this skill:**
```
Create a release announcement for [Notion brief URL]
```

The skill will:
1. Fetch the product brief from Notion
2. Analyze previous release announcements for style
3. Generate a complete announcement following the template
4. Update the Notion release announcement page
5. Ask which tool page to add the announcement to (e.g., Admin Portal, Form Builder)
6. Add a link to the announcement on that tool's documentation page

## Structure

```
release-announcement-skill/
├── SKILL.md                                    # Main skill documentation
├── README.md                                   # This file
├── templates/
│   └── release-announcement-template.md        # Standard template structure
└── examples/
    ├── scheduled-items-example.md              # Example: First BOP feature
    └── locale-specific-items-example.md        # Example: Feature with metrics
```

## What This Skill Does

### Automatically Creates Announcements With:
- **Problem Statement**: What gap existed before
- **Outcome**: What's now possible
- **Capabilities**: Specific UI features with examples
- **Business Impact**: Partner enablement and metrics
- **Technical Context**: Implementation details for engineers
- **Partner Communication**: External-facing summary

### Follows Established Patterns:
- Grapefruit Division's tone and style
- Specific examples with dollar amounts
- Emphasis on efficiency gains and business value
- Team celebration (automatically uses your pod from profile)
- Works for any Grapefruit pod: Raven, Phoenix, Kiwi, Dolphin, Mango

### Integrates with Notion:
- Fetches product briefs automatically
- Searches previous announcements for reference
- Updates release announcement pages
- Follows template structure

## Examples

### Basic Usage
```
Create a release announcement based on this brief:
https://www.notion.so/sure/Feature-Name-[id]
```

### With Context
```
Write a release announcement for Scheduled Items.
The brief is at: [URL]
This enables Accelerant's BOP launch.
```

## Template Structure

All announcements follow this structure:

1. **Internal Slack Announcement**
   - The Problem We Solved
   - The Outcome
   - Capabilities (with examples)
   - Why This Matters
   - Demo Video

2. **More Details** (collapsible)
   - Technical Summary
   - Partner Facing Announcement

See `templates/release-announcement-template.md` for the complete format.

## Writing Style Guidelines

### Tone
- Direct and clear
- Focused on business value
- Specific examples (not vague)
- Celebrate the team's work

### Structure
- Bold for feature names
- Bullets for capabilities
- Concrete examples with values
- Metrics when available

### Avoid
- Vague language without specifics
- Technical jargon without context
- Fabricating metrics or partners
- Long paragraphs (use bullets)

## Examples Included

**Scheduled Items** (`examples/scheduled-items-example.md`)
- First feature enabling BOP products
- Shows problem → solution → examples pattern
- Partner-specific context (Accelerant)

**Locale-Specific Items** (`examples/locale-specific-items-example.md`)
- Feature with hard metrics
- Shows four-part outcome structure
- Performance improvement emphasis

**Full Index** (`RELEASE_ANNOUNCEMENTS_INDEX.md`)
- Comprehensive list of all Product Set Up release announcements from 2025-2026
- Organized by date with Notion links
- Patterns categorized by feature type (high-impact, foundation, UI migrations)

## Pod Detection

The skill automatically detects your pod from your user profile (set via `/onboard`). If your pod isn't set or the skill needs clarification, it will ask which pod to credit in the announcement.

**Supported Pods:**
- Raven (Product Set Up)
- Phoenix (CDF)
- Kiwi (Forms & Claims)
- Dolphin (Core Platform)
- Mango (Form Builder)

## Integration

Works with:
- **Notion MCP**: Fetches briefs and previous announcements
- **Product Brief Skill**: Can reference approved briefs
- **Release Announcement Template**: Notion database template
- **Grapefruit Division Tooling Pages**: Adds announcements to tool documentation (Admin Portal, Form Builder, etc.)
- **User Profile**: Auto-detects pod from `/onboard` profile

## Contributing

To improve this skill:
1. Add new examples from successful releases
2. Update template if format changes
3. Document new patterns discovered
4. Keep style guidelines current with team preferences

## Related Skills

- **Product Management Skill**: Creates the initial brief
- **Notion Brief Publish Skill**: Publishes brief to Notion
- **Feature Request Analyzer Skill**: Identifies what to build

---

Created: January 2026
Based on: Raven Pod release announcement patterns from 2025-2026
