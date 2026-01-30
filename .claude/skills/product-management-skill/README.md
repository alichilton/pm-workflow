# Product Management Brief Creation Skill for Claude

## Description
A comprehensive Claude skill for creating insurance technology product briefs and user scenarios following Sure Platform's Grapefruit division standards.

## Purpose
This skill enables Claude to act as a senior product manager, creating detailed product documentation including:
- Product Briefs with comprehensive problem statements and solution definitions
- User Scenarios with detailed acceptance criteria
- Notion integration for documentation management
- Insurance partner integration specifications

## Key Features
- **Validation-First Approach**: Always verifies partners, scope, and assumptions before drafting
- **Structured Templates**: Follows Grapefruit Product Brief and Scenario templates precisely
- **Acceptance Criteria Standards**: Uses Given/When/Then format with proper consolidation
- **Notion Integration**: Seamlessly creates and manages documentation in Notion databases
- **Insurance Domain Expertise**: Understands Sure Platform, Surecraft, Config Driven Forms, and partner ecosystems

## Installation
1. Upload this skill to your Claude project or skills directory
2. Ensure you have Notion MCP integration configured
3. Reference the skill when creating product documentation

## Usage

### Starting a New Product Brief
Simply describe the feature or problem you're working on. Claude will:
1. Read the platform reference (`.claude/reference/surecraft-platform.md`) for service ownership, policy states, and architecture
2. Ask clarifying questions to validate partners and scope
3. Create a draft in an artifact for iteration
4. Refine based on your feedback
5. Save to `briefs/` folder when approved
6. Publish to Notion only when explicitly requested

### Example Workflow
```
You: "We need to improve our claims data capture for Canopy."

Claude: [Reads platform reference, then asks validation questions about partners, scope, timeline, UI requirements]

You: [Provides specific details]

Claude: [Creates draft brief in artifact]

You: [Reviews and provides feedback]

Claude: [Refines the brief]

You: "This looks good"

Claude: [Saves brief to briefs/ folder]

You: "Please publish to Notion"

Claude: [Creates brief and scenarios in Notion using notion-brief-publish-skill]
```

## Quality Standards
- **Never fabricates**: Only uses real partners and verified metrics
- **Always validates scope**: Explicitly confirms UI/configuration requirements
- **Competitive framing**: Emphasizes platform differentiation
- **Comprehensive detail**: Provides sufficient information for design, engineering, and QA
- **Iterative refinement**: Uses artifacts for collaboration before final publication

## Domain Context
- **Company**: Sure (insurtech platform)
- **Division**: Grapefruit
- **Common Systems**: Surecraft, Surelock, Config Driven Forms (CDF)
- **Teams**: Phoenix (CDF owners), Mango (form builder + claims)

## Communication Style
- Simple, clear, active tone
- Bias for brevity
- Avoids excessive adjectives without metrics
- Precise technical terminology
- Professional but collaborative

## Templates Included
1. **Grapefruit Product Brief Template** - Full product brief structure (Notion format)
2. **Scenario Brief Descriptor Template** - Individual scenario format (Notion format)
3. **Complete Output Example** - Full example showing exact formatting and content structure

See `examples/COMPLETE_OUTPUT_EXAMPLE.md` for a fully formatted product brief with scenarios.

## Best Practices
1. **Read platform reference first** - ensures correct service ownership, policy states, and architecture details
2. Start with clarifying questions
3. Validate all partners and use cases
4. Explicitly confirm scope boundaries
5. Draft in artifacts, save to `briefs/` folder before Notion
6. Consolidate acceptance criteria
7. Use verb + noun scenario titles
8. Include specific examples in Given clauses

## Support
This skill is maintained for Sure Platform's Grapefruit division product management needs. Update the skill as templates and standards evolve.

## Version
1.1.0 - Added platform reference as required reading before brief creation

## License
Internal use only - Sure Platform Grapefruit Division
