# Example Product Management Interactions

This file contains examples of how to effectively use the Product Management Brief Creation skill.

## Example 1: Starting a New Feature Brief

### Initial Request
```
User: "We need to improve API performance for policies with many tenants. TLL is experiencing slow response times."
```

### Good Response (Validation-First)
```
Claude: "I'd like to gather some details before creating the brief:

1. What specific response time issues is TLL experiencing? Do we have metrics on current vs. desired performance?
2. At what tenant count does performance become problematic?
3. Are there other partners experiencing similar issues, or is this TLL-specific?
4. Should the MVP include a configuration interface for partners to manage these settings, or is this purely a backend optimization?
5. Is there a target delivery timeline?
6. How does improved API performance differentiate Sure Platform competitively?"
```

### Poor Response (Assumption-Driven)
```
Claude: "Here's a draft brief for API performance improvements..."
[Creates brief with fictional metrics and assumptions]
```

## Example 2: Creating User Scenarios

### Context
Partner needs to create policies with multiple tenants using Config Driven Forms.

### Good Scenario Structure
```markdown
# Scenario: Create Multi-Tenant Policy

**Scenario #**: 1

**When the user...** needs to create a renters insurance policy covering multiple tenants

**They want to...** add all tenant information through a single form submission

**So they can...** capture complete policy data efficiently without multiple API calls or manual data entry

## Scenario Details

**User Persona**: Insurance Partner Administrator

**Context**: Partner is processing a new renters insurance application for a property with 5 tenants. They need to capture all tenant details (name, contact info, background check status) in one session and submit to Sure Platform.

**Functional Need**: 
- Add multiple tenant records within a single policy creation flow
- Validate each tenant's data before submission
- Submit complete policy with all tenant data in one API call

**Emotional Need**: 
- Confidence that all data is captured correctly
- Efficiency in data entry process
- No frustration from system slowdowns or errors

**Current Approach**: Partners currently either make multiple API calls to add tenants one-by-one, or collect data externally and use batch import processes.

**Pain Points**: 
- Multiple API calls increase latency and error potential
- Batch imports require additional tooling and workflows
- No real-time validation during data entry
- Poor user experience for partners

## Acceptance Criteria

AC1:
- Given a policy creation form with nested tenant entity capability
- And the user needs to add 5 tenants
- When the user submits the form with all tenant data
- Then all 5 tenant records are created and associated with the policy
- And the API response time is under 2 seconds
- And each tenant's data is validated before submission

AC2:
- Given a policy with varying numbers of tenants (such as 1 tenant, 5 tenants, 10 tenants, 50 tenants)
- When the form is loaded and data is entered
- Then the form remains performant during data entry
- And all tenant data is captured correctly regardless of count

AC3:
- Given a tenant record with invalid data
- When the user attempts to submit the form
- Then validation errors are displayed for the invalid tenant
- And the user can correct the errors without losing other tenant data
- And submission is prevented until all validations pass
```

### Poor Scenario Structure
```markdown
# Scenario: Tenant Management

The user wants to manage tenants on a policy.

AC1: User can add tenants
AC2: User can edit tenants
AC3: Form is fast
AC4: Data is validated
```

**Problems with poor example:**
- Vague scenario title (not verb + noun)
- Lacks context and persona details
- Missing Given/When/Then structure
- Overly generic acceptance criteria
- No specific examples or edge cases
- Each AC should be more detailed

## Example 3: Acceptance Criteria Consolidation

### Poor (Redundant ACs)
```
AC1:
- Given a policy with 10 tenants
- When the form is submitted
- Then all tenants are created

AC2:
- Given a policy with 20 tenants
- When the form is submitted
- Then all tenants are created

AC3:
- Given a policy with 50 tenants
- When the form is submitted
- Then all tenants are created
```

### Good (Consolidated with Examples)
```
AC1:
- Given a policy with varying numbers of tenants (such as 10 tenants, 20 tenants, 50 tenants)
- When the form is submitted
- Then all tenants are created correctly
- And the API response time is under 2 seconds regardless of tenant count
```

## Example 4: Business Impact Framing

### Poor (Vague Qualifiers)
```
"The current API performance is extremely slow and severely impacts partner satisfaction, creating major competitive disadvantages."
```

### Good (Specific Metrics and Competitive Angle)
```
"Policies with 50+ tenants currently take 8-12 seconds to load via the facts endpoint, causing partner timeout errors. TLL reports this causes abandonment in their application flow. Competitors like RentCover and Assurant offer sub-2-second response times for similar use cases, putting Sure Platform at a disadvantage when competing for large property management partners."
```

## Example 5: Scope Clarification Dialog

### User Request
```
"We need a configuration system for policy rules."
```

### Good Clarification Questions
```
Claude: "Before I draft this brief, let me clarify the scope:

1. Should this include a visual configuration interface for non-technical users, or is it API-only for MVP?
2. Which partners are requesting this capability and what specific rules do they need to configure?
3. What configuration capabilities exist today and what are their limitations?
4. Who would be the primary users - technical developers or business operations teams?
5. Are there examples of the types of rules that need to be configured (e.g., eligibility rules, pricing rules, coverage rules)?
6. What's the target delivery timeline and are there any dependencies on other systems?"
```

## Example 6: Notion Integration Workflow

### Creating Brief with Scenarios

```
User: "The brief looks good. Please create it in Notion."

Claude: "I'll create the brief in Notion. For the user scenarios, could you provide the link to the Scenarios database so I can add them to the correct location?"

User: "https://www.notion.so/workspace/scenarios-database-abc123"

Claude: [Uses notion-create-pages to create main brief, then creates each scenario in the scenarios database with proper linking]

"I've created the brief and all 3 scenarios in Notion:
- Main brief: https://notion.so/workspace/brief-xyz789
- Scenario 1: https://notion.so/workspace/scenario-1
- Scenario 2: https://notion.so/workspace/scenario-2
- Scenario 3: https://notion.so/workspace/scenario-3"
```

## Example 7: Scenario Title Formats

### Good Titles
- "Create multi-tenant policy" ✅
- "Propagate configuration changes" ✅
- "Transmit claims data via API" ✅
- "Validate tenant information" ✅
- "Configure eligibility rules" ✅

### Poor Titles
- "Multi-Tenant Policy Creation" ❌ (noun phrase)
- "Configuration Propagation Process" ❌ (too wordy)
- "The user creates policies" ❌ (includes "the user")
- "Creating Policies" ❌ (gerund, not imperative verb)

## Example 8: Partner Validation

### Poor Approach
```
User: "We need better claims handling."

Claude: "Here's a brief with examples from Acme Insurance and Beta Coverage..." 
[Fictional partners]
```

### Good Approach
```
User: "We need better claims handling."

Claude: "Which specific partners are requesting improved claims handling capabilities? I want to use their actual use cases rather than creating fictional examples."

User: "Canopy is requesting this. They currently use Typeform and CSV exports."

Claude: "Perfect. Let me gather a few more details:
1. What's their target timeline for moving to API-based claims?
2. What specific data points do they need to transmit?
3. Are there other partners with similar needs?
4. What are the limitations of their current Typeform/CSV process?"
```

## Example 9: Iterative Refinement

### User Feedback Loop
```
Claude: [Creates draft brief in artifact]

User: "The scope should exclude the visual configuration UI for MVP."

Claude: [Updates artifact with revised scope section]
"I've updated the scope to clarify that visual configuration UI is out of scope for MVP. The solution will be API-based only, with configuration managed through direct API calls or Surecraft for the initial release."

User: "Good. Also add that the performance improvement should target sub-2-second response times."

Claude: [Updates acceptance criteria with specific performance target]
"Updated. I've added the sub-2-second response time target to the acceptance criteria and business impact sections."
```

## Key Takeaways

1. **Always validate before creating**: Ask for real partners, metrics, and scope details
2. **Use concrete examples**: Include specific scenarios in Given clauses
3. **Consolidate ACs**: Use And clauses instead of creating redundant criteria
4. **Frame competitively**: Emphasize platform differentiation in business impact
5. **Iterate in artifacts**: Refine drafts before publishing to Notion
6. **Be specific**: Avoid vague qualifiers without supporting metrics
7. **Confirm scope explicitly**: Don't assume UI requirements
