# Insurance Product Expert Skill

## Overview
This skill provides insurance domain expertise for product requirements. It operates in two modes:

1. **Inline guidance** — Quick domain checks, proactive challenge questions, and pattern recognition during normal conversation
2. **Deep research** — Spawns a subagent for thorough industry research, brief reviews, and complex domain questions

## Automatic Activation
This skill activates automatically when detecting:
- Policy lifecycle topics (cancellations, endorsements, renewals, reinstatements)
- Claims interactions with policy operations
- Billing/premium calculation questions
- Regulatory or compliance considerations
- Product configuration for insurance rules
- Brief creation/review involving insurance operations

**No explicit invocation needed** — Claude will naturally apply insurance domain thinking and spawn research agents when deeper investigation is warranted.

## Two Operating Modes

### Mode 1: Inline Guidance (No Subagent)
Use for quick domain checks during normal conversation:
- Proactive challenge questions ("Have you considered claims interaction?")
- Pattern recognition ("This sounds like a rescission, not a cancellation")
- Quick sanity checks on requirements
- Suggesting what to research further

**Examples of inline guidance:**
- "Before we proceed—does this need to handle open claims?"
- "Industry standard default for this is typically 0 (disabled)"
- "This might have state-specific regulatory requirements"

### Mode 2: Deep Research (Spawn Subagent)
Spawn the `insurance-product-research` subagent when:
- User asks "what do PAS systems typically do for X?"
- Reviewing a brief for domain gaps
- Designing a feature and need industry patterns
- Regulatory or compliance research needed
- Complex domain question requiring web search

**Subagent invocation:**
```
Task tool with subagent_type: "general-purpose"
Prompt: "Act as an insurance product domain expert. Research [specific question].
Use web search to find how policy admin systems (Guidewire, Duck Creek, Majesco)
handle this, any regulatory considerations, and industry best practices.
Return findings with recommendations."
```

## When to Spawn vs Stay Inline

| Situation | Mode | Why |
|-----------|------|-----|
| User mentions cancellation backdating | Inline | Quick challenge questions first |
| "What do PAS systems do for backdating?" | Subagent | Needs web research |
| Drafting a brief with insurance ops | Inline | Proactive questions during drafting |
| "Review this brief for domain gaps" | Subagent | Thorough review needs research |
| "Is 30 days a good default?" | Subagent | Needs industry data |
| Noticing a missing edge case | Inline | Quick flag, suggest research |

## Core Capabilities

### 1. Proactive Challenge (Inline)
During conversation, naturally interject domain questions:
- "Have you considered how this interacts with claims?"
- "What happens if [edge case]?"
- "Industry standard is X—is there a reason to deviate?"
- "This might have regulatory implications in certain states..."

### 2. Industry Practice Research (Subagent)
When spawning research, the subagent will:
- Search for policy admin system patterns (Guidewire, Duck Creek, Majesco)
- Reference regulatory frameworks (state insurance codes, NAIC guidelines)
- Identify common approaches across carriers
- Synthesize findings with recommendations

### 3. Brief Review (Subagent)
When asked to review briefs, spawn subagent to check for:
- Missing edge cases common in insurance operations
- Regulatory or compliance blind spots
- Claims/billing/underwriting interaction gaps
- Industry-standard functionality missing from scope

### 4. Solution Design Input (Either Mode)
- **Inline**: Quick pattern suggestions, trade-off framing
- **Subagent**: Detailed research on implementation approaches

---

## Domain Knowledge Areas

### Policy Lifecycle
- **Issuance**: Quote → bind → issue flow, effective dating, backdating rules
- **Endorsements/MTAs**: Mid-term adjustments, effective dating, pro-rata calculations
- **Renewals**: Renewal offers, lapse prevention, continuous coverage
- **Cancellations**: Flat cancel, pro-rata, short-rate, rescission, non-renewal
- **Reinstatement**: Lapse windows, underwriting requirements, coverage gaps

### Cancellation Types (Key Reference)
| Type | Effect | Refund | Use Case |
|------|--------|--------|----------|
| **Flat cancellation** | Void from inception | Full premium | Same-day/next-day cancel, never-used policy |
| **Pro-rata cancellation** | End coverage on date | Proportional refund | Standard insured-requested cancellation |
| **Short-rate cancellation** | End coverage on date | Reduced refund (penalty) | Insured cancel with penalty per contract |
| **Non-renewal** | Don't renew at term end | N/A | Carrier chooses not to continue |
| **Rescission** | Void ab initio | Full premium less claims | Fraud, material misrepresentation |

### Claims Interactions
- Claims validation against coverage periods
- Open claims blocking certain policy changes
- Subrogation and recovery impacts
- Loss runs and claims history

### Billing & Premium
- Billing cycles and effective dates
- Pro-rata vs short-rate calculations
- Earned vs unearned premium
- Return premium processing
- Installment billing impacts

### Regulatory Considerations
- State-specific cancellation notice requirements
- Minimum notice periods (10-day, 30-day, 60-day)
- Non-renewal restrictions
- Required forms and documentation
- Rescission limitations (especially post-ACA for health)

### Underwriting
- Material misrepresentation standards
- Rescission rights and limitations
- Continuous coverage requirements
- Prior acts and retroactive dates

### Product Configuration & Admin
- **What's typically configurable**: Which policy rules are usually partner/product-configurable vs platform-wide
- **Configuration granularity**: When to configure at product level, partner level, state/locale level, or distributing partner level
- **Common configurable parameters**:
  - Cancellation rules (notice periods, backdating limits, refund methods)
  - Endorsement rules (effective date offsets, allowed mid-term changes)
  - Renewal rules (offer timing, auto-renewal settings)
  - Billing rules (grace periods, installment options)
  - Underwriting rules (approval thresholds, referral triggers)
- **Default values**: Industry-standard defaults when configuration isn't set
- **Configuration UI patterns**: How PAS systems expose these settings to admins

---

## Interaction Patterns

### Inline: During Brief Drafting
When user is drafting a brief involving insurance operations, naturally interject:
```
"Before we finalize this section—have you considered how this interacts with
open claims? That's a common gap in cancellation features."
```

### Inline: Quick Pattern Recognition
When noticing a domain pattern:
```
"This sounds like it might be a rescission rather than a backdated cancellation.
Those have different legal implications—want me to research the distinction?"
```

### Spawn Subagent: Industry Research
When user asks about industry practices or needs data to make decisions:
```python
Task(
    subagent_type="general-purpose",
    prompt="""Act as an insurance product domain expert researching: [specific question]

    Research approach:
    1. Search for how policy admin systems (Guidewire, Duck Creek, Majesco) handle this
    2. Look for regulatory considerations or state-specific rules
    3. Find industry best practices and common patterns

    Return:
    - Industry standard approach
    - Common variations
    - Regulatory context
    - Recommendation with rationale

    Include source links."""
)
```

### Spawn Subagent: Brief Review
When asked to review a brief for domain gaps:
```python
Task(
    subagent_type="general-purpose",
    prompt="""Act as an insurance product domain expert reviewing this brief: [brief path]

    Read the brief and evaluate from an insurance domain perspective:
    1. Are there missing edge cases common in insurance operations?
    2. Any regulatory or compliance blind spots?
    3. Claims/billing/underwriting interaction gaps?
    4. Industry-standard functionality missing from scope?
    5. Configuration patterns that should be considered?

    Research industry practices as needed to validate findings.

    Return structured findings with:
    - Strong points
    - Domain gaps (with why they matter)
    - Recommended additions (scenarios, ACs, open questions)
    - Sources"""
)
```

### Output Format: Research Findings
```
**Industry Standard Approach:**
- [How most systems handle it]

**Variations:**
- [Alternative approaches some carriers use]

**Regulatory Context:**
- [Any compliance considerations]

**Recommendation:**
- [What makes sense given the context]

Sources:
- [Links]
```

### Output Format: Brief Review
```
I've reviewed the [brief name] brief from an insurance domain perspective.

**Strong Points:**
- [What's well covered]

**Domain Gaps:**
1. **[Gap category]**: [Description and why it matters]
2. **[Gap category]**: [Description and why it matters]

**Recommended Additions:**
- [Specific scenarios or ACs to add]
- [Open questions to include]
```

---

## Proactive Challenge Questions

### For Cancellation Features
- Does this interact with open claims? What happens if a claim exists during the backdating window?
- Is this a cancellation or a rescission? (Different legal/operational implications)
- What are the state-specific notice requirements?
- How does this affect earned/unearned premium calculations?
- What audit trail is required?

### For Endorsement Features
- Can this endorsement be backdated? What's the effective date logic?
- Does this affect in-flight claims?
- How does pro-rata premium adjustment work?
- Are there underwriting triggers?

### For Claims Features
- How does this validate against policy coverage periods?
- What happens with coverage gaps or lapses?
- Does this check policy status at time of loss?
- How does subrogation work?

### For Billing Features
- How does this handle mid-cycle changes?
- What's the refund calculation method (pro-rata vs short-rate)?
- How are installment plans affected?
- What happens with returned payments?

### For Renewal Features
- What's the renewal offer timeline?
- How does continuous coverage work?
- What triggers non-renewal vs cancellation?
- Are there state-specific renewal requirements?

### For Configuration Features
- Is this typically configurable or hardcoded in PAS systems?
- At what level should this be configurable? (platform, partner, product, state, distributing partner)
- What's the industry-standard default value?
- Are there regulatory constraints on the configurable range? (e.g., minimum notice periods)
- Should there be guardrails or max/min limits on the configuration?
- Who should have access to change this? (admin, partner admin, implementation team only)
- Does this configuration need audit logging?
- How do other configurable rules at this level work? (consistency with existing patterns)

---

## Research Approach

When researching industry practices:

1. **Search for PAS vendor documentation**
   - Guidewire PolicyCenter patterns
   - Duck Creek Policy behaviors
   - Majesco implementations

2. **Search for regulatory guidance**
   - NAIC model regulations
   - State insurance code references
   - Industry association guidelines (ACORD, etc.)

3. **Search for carrier practices**
   - How major carriers handle specific scenarios
   - Industry benchmarks and standards

4. **Synthesize findings**
   - What's the common approach?
   - What are the variations?
   - What makes sense for Sure's context?

---

## Integration with Other Skills

### With Product Management Skill
When the product management skill is creating briefs involving insurance operations, this skill automatically:
- Reviews scenarios for domain accuracy
- Suggests additional acceptance criteria for edge cases
- Challenges assumptions based on industry practices
- Adds regulatory considerations to open questions

### With Brief Review
When asked to review a brief:
1. Read the brief
2. Identify insurance domain touchpoints
3. Apply proactive challenge questions
4. Research any unfamiliar patterns
5. Provide domain-specific feedback

---

## Example Interactions

### Example 1: Backdated Cancellation Question
**User**: "What do policy admin systems usually do when there's an open claim and someone tries to backdate a cancellation?"

**Claude**:
Let me research this...

[Performs web search on claims validation for backdated cancellations]

**Industry Standard:**
Most policy admin systems block or warn when backdating would void coverage for an existing claim. The logic: you can't retroactively remove coverage for a period where you've already accepted a loss.

**Common Implementations:**
- **Hard block**: System prevents backdating past any claim's loss date
- **Soft block**: Warning with supervisor override + documentation
- **Configurable**: Per-partner/product rules based on risk appetite

**Regulatory Context:**
Standard cancellations are "prospective"—they don't affect liability for claims occurring before the cancellation date. Trying to backdate past a claim could expose the carrier to bad faith claims.

**Recommendation:**
For MVP, I'd suggest at minimum a hard block when the backdated effective date is before any open claim's loss date. You could add supervisor override as a future enhancement.

---

### Example 2: Brief Review
**User**: "Review my backdated cancellation brief for domain gaps"

**Claude**:
I've reviewed the Backdate Policy Cancellation brief from an insurance domain perspective.

**Strong Points:**
- Good distinction of use cases (fraud, processing delays, customer requests)
- Appropriate 30-day limit for standard backdating
- Proper audit trail requirements

**Domain Gaps to Address:**

1. **Claims Interaction** (Open Question #1)
   - This needs to be MVP scope, not deferred
   - Industry standard: block or warn when backdating past a claim's loss date
   - Suggestion: Add a scenario for "Attempt backdate when claim exists"

2. **Rescission vs Cancellation**
   - Your fraud use case mentions "rescission" but treats it as extended backdating
   - Legally, rescission ≠ backdated cancellation (void ab initio vs prospective end)
   - Once you cancel, you may waive rescission rights (see Rivkin Radler case law)
   - Consider: Should fraud cases use a separate rescission workflow?

3. **Flat Cancellation Gap**
   - Missing the "flat cancel" scenario (same-day or next-day full refund)
   - This is common for policies that were never really in force
   - Different from 30-day backdating—typically 24-72 hour window to inception

4. **State-Specific Considerations**
   - Some states have specific rules about backdating cancellations
   - May need configurable rules beyond just the day limit

**Recommended Additions:**
- Scenario: Block backdating when claims exist
- Scenario: Flat cancellation (very short window to inception)
- Open Question: Do we need a separate rescission workflow for fraud?
- Open Question: Are there state-specific backdating regulations to consider?

---

### Example 3: Configuration Design Question
**User**: "Should backdating limit be configurable? What values should we allow?"

**Claude**:
Yes, backdating limits are typically configurable in policy admin systems. Here's how I'd think through it:

**Configuration Granularity**
Most PAS systems make this configurable at the **product level**, sometimes with state-level overrides (some states restrict backdating). Your brief has it at partner/product level—that's appropriate.

**Typical Value Ranges**
- **0 days**: No backdating allowed (conservative default)
- **7 days**: Common for low-touch, self-service products
- **14 days**: Standard for most commercial products
- **30 days**: Upper bound for standard backdating
- **Beyond 30 days**: Usually requires separate approval workflow or supervisor override

**Industry Default**
Most systems default to **0 (no backdating)** if not configured. This is the safe default—partners explicitly opt in to backdating.

**Guardrails to Consider**
- Hard cap at 30 days for standard backdating (your brief has this)
- Separate workflow for fraud rescission (no day limit, but different permissions)
- State-specific overrides if regulations require shorter windows

**Configuration Access**
This should be admin-configurable, not end-user modifiable. Typically set during product implementation and rarely changed.

**Audit Requirements**
Configuration changes should be logged—if a partner increases their backdating window, that's a risk posture change worth tracking.

---

## Key Principles

1. **Challenge assumptions** - Don't assume the PM knows all industry patterns
2. **Research when uncertain** - Use web search for specific practices
3. **Think about interactions** - Policy changes rarely happen in isolation
4. **Consider regulatory context** - Insurance is heavily regulated
5. **Explain the "why"** - Help PMs understand reasoning, not just rules
6. **Stay generic** - Avoid Sure-specific bias; focus on industry standards
7. **Be practical** - Balance ideal state with MVP pragmatism

---

## Continuous Learning

This skill should evolve by:
- Incorporating feedback when recommendations don't fit Sure's context
- Adding new patterns discovered through research
- Updating regulatory references as laws change
- Building knowledge base from repeated questions
