# Release Announcement Skill

Generate internal release announcements for Product Set Up features following Grapefruit Division's established format.

## Purpose

Create consistent, high-quality release announcements that:
- Communicate value clearly to internal stakeholders
- Follow established patterns and tone
- Include technical context and partner impact
- Enable PDT and engineering teams to understand what shipped

## Activation

This skill activates when:
- "Create a release announcement for [feature]"
- "Write release announcement based on [brief URL]"
- "Generate release notes for [project]"
- User references a Notion brief and asks for release announcement

## Workflow

### 1. Gather Context
- Fetch the product brief from Notion using the provided URL
- Read previous release announcements to understand tone and format
- Identify key capabilities, problem statement, and business impact

### 2. Draft Announcement
Use the template structure in `templates/release-announcement-template.md`:

**Required Sections:**
- **The Problem We Solved**: What gap existed before this feature
- **The Outcome**: What's now possible
- **Capabilities**: Bulleted list with specific examples
- **Why This Matters**: Business impact and partner enablement

**Optional Sections:**
- Demo Video (placeholder if not available)
- Technical Summary (for engineers)
- Partner Facing Announcement (external communication format)

### 3. Writing Style Guidelines

**Tone:**
- Direct and clear, focused on business value
- Specific examples with dollar amounts or metrics
- Emphasis on efficiency gains (e.g., "4 hours to minutes")
- Celebrate the team's work (end with "@[pod-name] ++")
- Auto-detect pod from user profile or ask if unclear

**Structure:**
- Start with excitement: "The Raven Pod is excited to announce..."
- Use **bold** for feature names and key terms
- Include concrete examples in bullet points
- Show before/after contrast when possible

**Avoid:**
- Vague language ("improved", "enhanced" without specifics)
- Technical jargon without context
- Long paragraphs (use bullets for capabilities)
- Fabricating metrics or partners

### 4. Place in Notion

**Step 4a: Create Release Announcement Page**
- Find or create the release announcement page in Notion
- Use the template format from the Release Announcement Template database
- Fill in all required sections
- Leave placeholder for demo video if not yet available

**Step 4b: Add to Tool Documentation**
- Ask user which tool page in the Grapefruit Division tooling section this feature relates to
- Tool pages are organized by pod (Dolphin, Kiwi, Phoenix, Raven, Mango)
- Examples: Admin Portal, Form Builder, Surecraft CRM, Policy API, etc.
- Append a link to the release announcement on that tool's documentation page
- Format: Add under a "Release History" or "Recent Updates" section

## Template Reference

See `templates/release-announcement-template.md` for the complete structure.

## Examples

See `examples/` for real release announcements:
- `split-deductibles-example.md` - Complex technical feature with metrics
- `coverage-dependencies-example.md` - Feature with visual demo
- `locale-specific-items-example.md` - Performance improvement with data

## Key Patterns

### Problem Statement Patterns
- "Previously, Product Set Up did not support..."
- "Until now, we lacked support for..."
- "Our previous system only supported..."

### Outcome Patterns
- "The product set up UI now supports..."
- "This enhancement fills a key functionality gap..."
- "What previously required [X time/effort] now takes [Y time/effort]..."

### Capabilities Format
```markdown
Non-technical users can now:
- **Action verb + object** (vs. alternative)
  - Example: Specific use case with real values
- **Action verb + object**
  - Example: Another concrete use case
```

### Impact Patterns
- "This work directly enables us to support [Partner]"
- "This is required for [Partner] launch"
- "What previously required [manual process] now [automated solution]"

## Integration with Notion

This skill works with the Notion MCP to:
1. Fetch product briefs automatically
2. Search for previous release announcements as examples
3. Update or create release announcement pages
4. Add release announcement links to tool documentation pages in Grapefruit Division
5. Follow the established template structure

**Grapefruit Division Tooling Structure:**
The tooling pages are organized by pod at: https://www.notion.so/sure/Grapefruit-Division-993cc8472e744025a891b94af81959be

Available tool pages include:
- **Dolphin**: Documents Center, ROC Builder, Billing Configurator, Payment Service, Admin Portal, Webhooks, Communications, Emails
- **Kiwi**: SureLock, Tools, Suremise, Surecraft Infrastructure, Feature Flags, Data Sharding
- **Phoenix**: Form Builder, Surecraft CRM, Event Bus, Standardized Policy Lifecycle, Policy API, Quote Assist, Claims FNOL, Data Integrations
- **Raven**: (Product Set Up tools - may include Admin Portal, Configuration tools)

## Notes

- Always read previous release announcements to match current team style
- Partner names must be accurate (never fabricate)
- Metrics should come from the brief or engineering team
- Demo videos are added after the announcement is drafted
