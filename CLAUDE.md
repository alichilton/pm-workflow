# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This repository contains Claude skills for product management workflow at Sure Platform's Grapefruit division:

1. **Product Management Skill**: Creates Product Briefs and User Scenarios following organizational templates
2. **Notion Brief Publish Skill**: Publishes approved briefs to Notion with inline databases
3. **Surecraft Prototypes Skill**: Generates HTML/CSS prototypes matching Surecraft's visual design
4. **Insurance Product Expert Skill**: Provides insurance domain expertise for requirements validation
5. **Feature Request Analyzer Skill**: Analyzes the Feature Request dashboard to identify patterns and prioritization opportunities
6. **Competitive Analyzer Skill**: Surfaces competitor, partner, and industry intelligence
7. **Insurance Rating Analyzer Skill**: Analyzes insurance rating workbooks to extract rating steps, inputs, and table normalization requirements
8. **Remotion Best Practices Skill**: Domain-specific knowledge for Remotion video creation in React
10. **Filing-to-Config Skill**: Generates Surecraft Product Configuration JSON from insurance filing documents

## Repository Structure

```
.claude/
├── commands/
│   └── today.md                            # Daily standup command (/today)
├── reference/
│   └── surecraft-platform.md               # Platform architecture reference (services, events, shards)
└── skills/
    ├── product-management-skill/
    │   ├── SKILL.md                        # Main skill (auto-loaded by Claude Code)
    │   ├── QUICK_REFERENCE.md              # Essential validation questions and checklists
    │   ├── templates/notion/
    │   │   ├── product-brief-notion-template.md
    │   │   └── scenario-notion-template.md
    │   └── examples/
    │       ├── EXAMPLES.md                 # Good/poor comparison examples
    │       └── COMPLETE_OUTPUT_EXAMPLE.md  # Full formatted brief with scenarios
    │
    ├── notion-brief-publish-skill/
    │   └── SKILL.md                        # Notion publication workflow
    │
    ├── insurance-product-expert-skill/
    │   └── SKILL.md                        # Insurance domain expertise
    │
    ├── feature-request-analyzer-skill/
    │   └── SKILL.md                        # Feature request analysis and prioritization
    │
    ├── competitive-analyzer-skill/
    │   └── SKILL.md                        # Competitor and market intelligence
    │
    ├── insurance-rating-analyzer-skill/
    │   └── SKILL.md                        # Rating workbook analysis and documentation
    │
    ├── surecraft-prototypes-skill/
    │   ├── SKILL.md                        # Main skill for prototyping
    │   ├── templates/
    │   │   ├── base-template.html          # HTML template structure
    │   │   └── base-styles.css             # Design system CSS
    │   ├── reference-screenshots/          # Screenshots of Surecraft UI patterns
    │   └── examples/                       # Example prototypes
    │
    ├── remotion-best-practices/
    │   ├── SKILL.md                        # Main skill for Remotion
    │   └── rules/                          # Domain-specific rules for animations, audio, etc.
    │
    └── filing-to-config-skill/
        ├── SKILL.md                        # Main skill for filing-to-config
        └── reference/
            └── configuration-outline-generator.md  # Phase 1 methodology for outline generation

briefs/                                     # Approved product briefs (kebab-case .md files)
prototypes/                                 # Generated prototypes (organized by brief name)
product-marketing/                          # Product marketing video projects
└── sculpt-conversational-ui-explainer/     # Remotion project for Sculpt explainer video
```

## Key Skill Behaviors

### Validation-First Workflow
1. **Read platform reference first** (`.claude/reference/surecraft-platform.md`) for service ownership, policy states, and architecture
2. Never fabricate partners, metrics, or use cases
3. Always ask validation questions before drafting:
   - Which specific partners need this?
   - What's the scope (API-only vs UI)?
   - Are there hard metrics?
4. Create drafts in artifacts for iteration before Notion

### Template Adherence
- All output must match Notion templates exactly
- Product briefs: `.claude/skills/product-management-skill/templates/notion/product-brief-notion-template.md`
- Scenarios: `.claude/skills/product-management-skill/templates/notion/scenario-notion-template.md`
- Acceptance criteria use numbered format (AC1, AC2) with Given/When/Then bullets
- Save approved briefs to `briefs/` folder using kebab-case naming (e.g., `multi-tenant-api-performance.md`)

### Scenario Standards
- Titles use verb + noun format: "Create multi-tenant policy" not "Policy Creation"
- Consolidate related ACs using And clauses
- Include specific examples in Given clauses using 'such as...' format

## Domain Context

- **Company**: Sure (insurtech platform)
- **Division**: Grapefruit
- **Systems**: Surecraft (product config), Surelock (auth), Config Driven Forms (CDF)
- **Teams**: Phoenix (CDF), Kiwi, Mango (form builder + claims), Dolphin, Raven

For detailed platform architecture (services, events, multi-tenant shards), see `.claude/reference/surecraft-platform.md`.

## Available CLI Tooling

### Product Configuration CLI

**Command:** `product-configuration-cli`

**Purpose:** Programmatic access to the Surecraft Product Configuration API. Enables agents to create, read, update, and manage product configurations directly.

**Installation Status:** Globally installed and available for all agents.

**Key Capabilities:**
- Manage companies, underwriters, products
- Configure coverages with levels, deductibles, coinsurances
- Create assessments (underwriting questions)
- Set up plans and offerings
- Activate locales (states/territories)
- Validate and publish products

**Authentication:**
Uses profile-based authentication. Profiles must be configured with refresh tokens from Surecraft Admin Portal cookies (`X-Sure-Refresh`).

```bash
# List configured profiles
product-configuration-cli profiles list

# Use a specific profile
product-configuration-cli -p chubb-qa products list
```

**Environment Safety (AI Agents MUST follow):**
- **PROD** (`-prod` profiles): NEVER run create/update/delete without explicit user confirmation. Always confirm: "This will modify PRODUCTION. Type 'yes' to confirm."
- **SANDBOX** (`-sandbox` profiles): Do NOT run write operations unless user specifically requests. Confirm once before proceeding.
- **QA** (`-qa` profiles): May proceed with write operations if user intent is clear from context. Read operations always safe.
- When user references a partner without specifying environment (e.g., "Chubb"), MUST run `profiles list` and ask which environment to use if multiple exist.

**Output Options:**
- `--json` - JSON output (scriptable)
- `--pretty` - Colorized JSON
- `--dry-run` - Preview without executing (write operations)
- `--output-field <path>` - Extract specific fields

**Documentation:** Run `product-configuration-cli --help` for complete command reference.

**Use Cases:**
- Implementing product configurations from rating analysis
- Cloning products across environments
- Bulk configuration operations
- Automated product setup workflows

## Communication Style

- Simple, clear, active tone
- Bias for brevity
- Avoid excessive adjectives without metrics
- Use hard metrics when they exist; never fabricate numbers

### Writing Style for Documentation
- **No em-dashes**: Use commas, periods, or parentheses instead of em-dashes (—)
- **Natural language**: Write like a human, not like AI-generated content
- **Avoid filler phrases**: Skip "it's important to note", "it's worth mentioning", etc.
- **Direct statements**: Say what you mean without hedging

## Notion Brief Publish Skill

### Purpose
Publish approved product briefs to Notion's Grapefruit Projects database with inline databases preserved.

### Key Workflow
1. Duplicate the Grapefruit template (ID: `2e7fcd76-2280-800b-bfd9-e5e5f8b90624`)
2. Fetch duplicated page to get inline database URLs
3. Update content sections using `replace_content_range` (NOT `replace_content`)
4. Populate User Scenarios and Deliverables Tracker databases

### Critical Rules
- Never use `replace_content` - it removes inline database blocks
- Use `replace_content_range` for individual sections
- Template duplication is required for inline databases (Notion API limitation)

## Surecraft Prototypes Skill

### Purpose
Generate HTML/CSS prototypes that match Surecraft's visual design system, based on approved Product Briefs.

### Workflow
1. **Brief First**: Start with an approved brief from `briefs/`
2. **Screenshot Analysis**: User provides screenshots of existing Surecraft UI
3. **Design System Learning**: Extract colors, typography, components from screenshots
4. **Prototype Generation**: Create self-contained HTML/CSS matching the platform style
5. **Output**: Save to `prototypes/[brief-name]/`

### Key Behaviors
- Always ask which user scenarios to prototype before starting
- Request reference screenshots for similar existing features
- Prototypes are self-contained (no external dependencies)
- Works by opening HTML file directly in browser
- Update design system in SKILL.md as new patterns are learned from screenshots

## Insurance Product Expert Skill

### Purpose
Provides insurance domain expertise to help think through product requirements, challenge assumptions, and ensure solutions align with industry best practices.

### Activation
- **Automatic**: Activates when detecting insurance operations in conversation
- No explicit invocation needed—naturally applies domain thinking

### Two Operating Modes
1. **Inline guidance**: Quick domain checks, proactive challenge questions, pattern recognition during normal conversation
2. **Deep research (subagent)**: Spawns research agent for thorough industry research, brief reviews, and complex domain questions

### When Subagent is Spawned
- User asks "what do PAS systems typically do for X?"
- "Review this brief for domain gaps"
- Designing a feature and needing industry patterns
- Regulatory or compliance research needed

### Domain Coverage
- Policy lifecycle (issuance, endorsements, cancellations, renewals, reinstatement)
- Claims interactions with policy operations
- Billing and premium calculations
- Regulatory and compliance considerations
- Product configuration patterns (what's configurable, at what level, defaults)

## Feature Request Analyzer Skill

### Purpose
Analyze the Grapefruit Feature Request dashboard to identify patterns, high-value opportunities, and prioritization insights.

### Data Source
- **Database**: Feature Requests
- **Notion URL**: https://www.notion.so/sure/212fcd762280808c85b1f0caaa55feb3
- **Data Source ID**: `collection://212fcd76-2280-80f2-9f86-000bef576561`

### Activation
- "Analyze feature requests"
- "What should we prioritize?"
- "Review the backlog"

### Standard Analyses
1. **Overview Stats**: Total open, roadmapped %, unassigned %
2. **High-Impact by Domain**: Which domains have the most high-impact items
3. **Partner Volume**: Which partners are requesting the most
4. **Multi-Partner Requests**: Items serving multiple partners (highest leverage)
5. **Unroadmapped High-Impact**: Quick win candidates
6. **Pod Workload**: Team capacity and backlog distribution

### Key Properties
- Impact: High / Medium / Low
- Domain: Documents, Connect, Offering, Product Definition, Rater, CRM, Policy, Emails, Locales, Company, Reporting
- Partner Requested: Canopy, Connect, Chubb, Amtrust, Mutual of Omaha, Mastercard, Internal, Jewelers Mutual, Toyota, Zillow
- Pod: Dolphin, Finansure, Phoenix, Raven, Kiwi
- Roadmapped?: Yes/No

## Competitive Analyzer Skill

### Purpose
Surface competitive intelligence and market signals relevant to Sure Platform's Grapefruit division.

### Activation
- Direct: "What's happening with competitors?" or "Competitive analysis"
- Automatic: Runs as part of `/today` daily standup

### Intelligence Categories

**Insurtech Competitors:**
- Guidewire, Duck Creek, Majesco, Socotra, Insurity
- Track: Product launches, feature announcements, partnership wins, funding

**Industry News:**
- Insurance Journal, Coverager, InsurTech News
- Track: Market trends, regulatory changes, technology adoption

**Partner Signals:**
- Canopy, Jewelers Mutual, AmTrust, Chubb, Mutual of Omaha, Toyota
- Track: Product launches, distribution partnerships, leadership changes

### Output Format
- 3-5 most relevant items from last 7 days
- Each item includes "why it matters" context
- Prioritize actionable insights over general news

## Insurance Rating Analyzer Skill

### Purpose
Analyze insurance rating workbooks (Excel or CSV) to extract rating steps, identify enrichment lookups, document required inputs, and normalize tables for platform configuration.

### Activation
- User provides Excel rating workbooks or CSV tables
- "Break down rating steps" or "document rating logic"
- "What inputs are needed for rating"
- "Table normalization" questions
- Reverse-engineering rating methodology from Excel

### Capabilities
1. **Rating step extraction** from Excel formulas or CSV table structures
2. **Input inventory** identification and specification
3. **Enrichment step detection** (supporting lookups that derive rating inputs)
4. **Table normalization** for platforms with lookup constraints
5. **Output connection mapping** showing data flow between steps

### Key Behaviors
- Always examines the ENTIRE workbook systematically before analyzing
- Extracts actual formulas (not just values) to understand calculation logic
- Identifies parallel calculation tracks (e.g., Building vs BPP)
- Documents ALL coverages including optional endorsements
- Creates visual flow diagrams showing data dependencies

### Deliverables
1. **Rating Step Breakdown**: Complete step-by-step documentation with formulas
2. **Input Specifications**: All inputs needed for purchase flow
3. **Table Normalization Requirements**: Tables needing restructuring for platform constraints

### Works With
Commercial lines (BOP, WC, GL), Personal lines (HO, Auto), Specialty lines, any insurance product

## Remotion Best Practices Skill

### Purpose
Provides domain-specific knowledge for creating videos in React using Remotion.

### Activation
Automatically applies when working with Remotion code.

### Coverage
- Animations, timing, and interpolation curves
- Audio and video embedding, trimming, and effects
- Compositions and sequencing patterns
- Captions (transcription, SRT import, display)
- 3D content with Three.js
- Charts, text animations, transitions
- Asset management (images, fonts, GIFs, Lottie)

### Project Location
Product marketing videos are in `product-marketing/`. Current project:
- `sculpt-conversational-ui-explainer/` - Remotion project for Sculpt AI explainer video

### Running Remotion Projects
```bash
cd product-marketing/sculpt-conversational-ui-explainer
npm run dev   # Start Remotion studio
```

## Filing-to-Config Skill

### Purpose
Generate Surecraft Product Configuration JSON from insurance regulatory filing documents by first creating a comprehensive configuration outline, then mapping it to the platform schema.

### Activation
- "Configure a product from these filings"
- "Generate product config from Master Rules"
- "Create product definition for [state/product]"
- "Extract product configuration from Underwriting Guidelines"
- Working with insurance filing documents (Master Rules, UWG, rate sheets, forms)

### Two-Phase Workflow

**Phase 1: Configuration Outline Generation**
Uses the Insurance Product Configuration Outline Generator methodology to create a complete implementation-ready outline covering:
1. Product Definition (metadata, jurisdiction, effective date)
2. Coverages (all options, limits, dependencies)
3. Deductibles (options, relationships, mandatory requirements)
4. Eligibility Criteria (all rules as logical expressions)
5. Insurable Objects (physical attributes of insured items)
6. Assessments (evaluations, scores, derived values)
7. Rating Variables (all premium calculation factors)
8. Endorsements (forms, eligibility, pricing)
9. Coverage Packages (bundled endorsements)
10. Operational Requirements (processing rules, constraints)

**Phase 2: Schema Mapping**
Maps the configuration outline to Surecraft Product Configuration JSON schema.

### Key Distinction: Attributes vs Assessments

**Insurable Object Attributes**: Physical characteristics
- Square footage, roof material, year built, pool presence, construction type

**Assessments**: Evaluations, calculations, or third-party data
- Territory assignment, fire department distance, prior claims history, insurance risk score, wildfire risk classification

**Decision Rule**: If it requires evaluation, calculation, or third-party data → Assessment. If it's an observable property of the object → Attribute.

### Input Documents Expected
- Master Product Rules / Program Manual
- Underwriting Guidelines
- Rate pages / Rate Order of Calculation
- Policy forms and endorsements
- State-specific filing documents

### Key Principles
- **Fidelity to filing**: Never invent data not in source documents
- **Conservative defaults**: Flag ambiguity rather than guess
- **Valid output**: Always produce schema-compliant JSON
- **Transparency**: Surface uncertainties with review flags
- **Comprehensive extraction**: Extract ALL rules, coverages, and variables from filing

### Reference Materials
See `.claude/skills/filing-to-config-skill/reference/` for:
- `configuration-outline-generator.md` - Complete Phase 1 methodology
- `schema-quick-reference.md` - Platform JSON schema structure (if available)
- Example product configurations

### Supported Product Types
- Homeowners (HO-3, HO-5, DP-3, etc.)
- Auto
- AD&D (Accidental Death & Dismemberment)
- AME (Accident Medical Expense)
- Critical Illness
- Combination products (AD&D + AME, AD&D + CI, etc.)
- Other Property & Casualty products

## Onboarding Command (/onboard)

### Purpose
Welcome new PMs and collect their profile information for personalized skill behavior.

### Activation
Type `/onboard` in Claude Code.

### Information Collected
- **Name**: For personalization
- **Role**: PM, TPM, Designer, Engineering Lead, etc.
- **Pod**: Phoenix, Kiwi, Mango, Dolphin, Raven, Finansure
- **Shortcut username**: Powers `/today` to find their stories
- **Domains**: Filters feature requests to relevant areas

### Output
Saves profile to `.claude/user-profile.json` (gitignored).

## Daily Standup Command (/today)

### Purpose
Aggregate work across all PM data sources into a morning summary.

### Activation
Type `/today` in Claude Code.

### Data Sources Queried
1. **Shortcut**: Stories assigned to you, grouped by workflow state
2. **Grapefruit Projects**: In-flight projects (In Discovery, In Development, In UAT, Ready for Launch)
   - Data Source ID: `collection://d275e1ec-d53a-4a79-b820-c0117e6019ef`
3. **Event Log**: Recent project events (last 14 days) - schedule changes, blockers
   - Data Source ID: `collection://06ea81f7-6172-4446-8739-244fc64a16af`
4. **Feature Requests**: High-impact unroadmapped items (updated last 7 days)
   - Data Source ID: `collection://212fcd76-2280-80f2-9f86-000bef576561`
5. **Briefs folder**: Status of briefs in `briefs/`
6. **Competitive intel**: Recent news via web search

### Output
- Stories in progress and backlog
- Grapefruit projects by status
- Recent events and schedule changes
- Feature requests to review
- Brief status
- Competitive intel highlights
- Suggested priorities for the day
