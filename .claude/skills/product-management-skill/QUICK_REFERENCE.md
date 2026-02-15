# Quick Reference Guide

## Essential Validation Questions

### For Any New Feature
1. Which specific partners need this?
2. What's their actual use case?
3. Should MVP include a UI?
4. Who are the primary users?
5. What's the competitive angle?
6. Are there hard metrics?

### For API/Integration Features
1. What's the current performance/process?
2. What's the target performance/capability?
3. Which partners are affected?
4. What's the timeline?
5. Are there dependencies on other systems?

### For Configuration/Admin Features  
1. Who will configure this - technical or non-technical users?
2. What level of UI is needed for MVP?
3. What's being configured (rules, settings, data)?
4. How is this configured today?
5. What are the limitations of current approach?

## Acceptance Criteria Checklist

- [ ] Uses numbered format (AC1, AC2, etc.)
- [ ] Given/When/Then structure with separate bullets
- [ ] Consolidates related requirements with And clauses
- [ ] Includes specific examples using 'such as...' format
- [ ] No redundant ACs testing same functionality
- [ ] Each AC is testable and specific

## Scenario Title Formula

**Format**: [Verb] + [Noun/Object]

**Examples**:
- Create multi-tenant policy
- Propagate configuration
- Transmit claims data
- Validate information
- Configure rules

**Avoid**:
- Noun phrases ("Policy Creation")
- Gerunds ("Creating Policies")  
- "The user" prefix
- Process-focused titles

## Business Impact Framework

### Structure
1. **Current State**: What's the problem with metrics if available
2. **Partner Impact**: How it affects specific partners
3. **Competitive Angle**: How this differentiates Sure Platform
4. **Market Opportunity**: What this enables

### Example
"Policies with 50+ tenants take 8-12 seconds to load via the facts endpoint (measured in production). TLL reports this causes application flow abandonment. Competitors offer sub-2-second response times for similar use cases. Improving this performance makes Sure Platform more competitive when pursuing large property management partners."

## Scope Definition Template

### In Scope (MVP)
- API endpoint enhancements for [specific capability]
- Support for [specific use cases]
- Performance optimization to achieve [specific target]
- Integration with [specific systems]

### Out of Scope (Future)
- Visual configuration interface (planned for Phase 2)
- Support for [advanced use cases]
- Integration with [additional systems]
- [Nice-to-have features]

## Partner Use Case Format

**[Partner Name]**
- **How they encounter this problem**: [Specific workflow or situation]
- **Specific impact**: [Quantified or clearly described impact]

**Example**:
**TLL (The Lifetime Lettings)**
- **How they encounter this problem**: When managing policies with 50+ tenants, their facts endpoint calls timeout after 8-12 seconds, causing application flow abandonment
- **Specific impact**: Estimated 15-20% abandonment rate on large property applications due to performance issues

## Common Pitfalls

| Pitfall | What to Do Instead |
|---------|-------------------|
| Creating fictional partners | Ask for specific real partners |
| Assuming "no UI" for MVP | Explicitly ask about UI requirements |
| Using "extremely" without metrics | Provide metrics or remove qualifier |
| Redundant ACs | Consolidate with And clauses |
| Noun phrase scenario titles | Use verb + noun format |
| Drafting directly in Notion | Create draft in artifact first |
| Making up numbers | Only include verified metrics |

## Notion Workflow

1. **Gather requirements** → Ask validation questions
2. **Create draft** → Use artifact for iteration
3. **Refine** → Incorporate feedback
4. **Get approval** → Confirm ready for Notion
5. **Ask for database link** → Get Scenarios database URL
6. **Create in Notion** → Use MCP tools
7. **Provide links** → Share created pages

## Given Clause Examples

### With Specific Examples
```
Given a policy with varying tenant counts (such as 5 tenants, 10 tenants, 50 tenants)
Given a form with different entity types (such as tenant, guarantor, co-applicant)
Given various API response scenarios (such as success, validation error, timeout)
```

### With Context
```
Given a partner administrator creating a new policy
And the policy requires 10 tenant records
And each tenant has contact information and background check data
```

## When to Consolidate ACs

### Consolidate When:
- Testing same functionality with different data
- Related conditions that occur together
- Multiple outcomes from single action

### Keep Separate When:
- Different user goals or workflows
- Distinct functional areas
- Different error/edge cases

## Team and System Reference

### Teams
- **Phoenix**: Config Driven Forms owners
- **Mango**: Form builder + claims domain

### Systems
- **Surecraft**: Product configuration platform
- **Surelock**: Authentication system
- **Config Driven Forms (CDF)**: Data capture forms

### Partners (Example Context)
- **TLL**: The Lifetime Lettings - renters insurance
- **Canopy/AmTrust**: Claims processing
- Various property management companies

## Status and Planning

### Brief Status Options
- Not Started
- In Progress  
- In Review
- Approved
- In Development
- Completed

### Typical Objectives
- Partner enablement
- Platform enhancement
- Performance improvement
- Integration expansion
- Operational efficiency
