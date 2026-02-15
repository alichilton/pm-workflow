# ChatGPT App Distribution Channel

## Executive Summary

ChatGPT apps represent a new distribution primitive for embedded insurance. Users can discover, quote, and purchase insurance inside conversations, aligning directly with Sure's core model of meeting customers where they already are.

**Market signal**: A prospect recently told us they searched for Sure on ChatGPT and couldn't find us. This is happening now, not hypothetically.

**Timing**: OpenAI recently opened ChatGPT apps to partners. Current partners include Zillow, Expedia, Booking.com (adjacent verticals, but no dedicated insurance platform). First-mover opportunity exists.

---

## The Opportunity

### What Are ChatGPT Apps?

Interactive widgets that appear directly within ChatGPT conversations. Users can browse, compare, and transact without leaving the chat. Three display modes:

- **Inline**: Cards and lists embedded in conversation flow
- **Fullscreen**: Complex workflows like checkout
- **Picture-in-picture**: Background tasks

The architecture uses Model Context Protocol (MCP), a standard for connecting apps to LLMs. When a user asks about insurance, ChatGPT reads tool descriptions and decides which app to surface.

### Why This Matters for Sure

| Sure Strength | ChatGPT App Opportunity |
|---------------|------------------------|
| API-first platform | MCP tools map directly to existing APIs |
| Embedded distribution | Conversation = new embed surface |
| Pre-built products (Connect) | Ready-to-deploy quote/bind flows |
| Multi-carrier network | Can surface best option per user context |

### Competitive Landscape

Current ChatGPT app partners in adjacent spaces:
- **Zillow**: Real estate (natural insurance cross-sell)
- **Expedia, Booking.com**: Travel (travel insurance opportunity)
- **No dedicated insurance platform yet**

Insurance-specific gap exists. First mover captures the "insurance" intent category.

---

## Strategic Fit

### Alignment with Sure's Mission

Sure's model is "embedded insurance everywhere." ChatGPT apps extend this to conversational interfaces, the next major user interaction paradigm.

### Existing Assets We Can Leverage

1. **Sure Connect APIs**: Pre-built products (renters, travel, warranties) with existing quote/bind endpoints
2. **llms.txt**: Already deployed at sureapp.com for AI SEO, provides context layer
3. **Multi-carrier relationships**: Can offer competitive options without building new carrier integrations
4. **Surecraft UI patterns**: Widget design can adapt existing component library

### Build vs. Wait

| Build Now | Wait |
|-----------|------|
| First-mover in insurance category | Competitors establish presence |
| Learn conversational UX early | Play catch-up on UX patterns |
| Low technical lift (days, not months) | Same lift later, less advantage |
| Signal innovation to prospects/partners | Miss "AI-native" positioning window |

**Recommendation**: Build now. The technical investment is minimal and learning velocity matters more than perfection.

---

## Proposed Approach

### Phase 1: Scaffold & Learn (4-6 weeks)

**Goal**: Ship minimal app with one product, learn ChatGPT UX patterns

**Scope**:
- Single product: Renters insurance (simple, high-volume, quick quote)
- Core flow: Quote → Coverage selection → Bind
- Sure-branded experience

**Deliverables**:
- MCP server exposing quote/bind tools
- React widget for inline quote cards and fullscreen checkout
- Integration with Sure Connect renters API

**Success criteria**:
- App live in ChatGPT
- End-to-end quote-to-bind flow functional
- Baseline metrics established

### Phase 2: Expand Product Catalog (Q2)

**Goal**: Cover primary embedded insurance use cases

**Scope**:
- Add travel insurance (adjacency with booking queries)
- Add warranty products (adjacency with purchase queries)
- Cross-sell triggers based on conversation context

**Success criteria**:
- 3+ products live
- Cross-sell conversion rate measured
- Product-market fit signals from usage data

### Phase 3: Partner Distribution (Q3+)

**Goal**: Enable carrier partners to distribute via ChatGPT

**Scope**:
- White-label ChatGPT app capability
- Partner-branded or co-branded experiences
- "Powered by Sure" embedded distribution

**Success criteria**:
- At least one carrier partner live
- Partner GTM playbook established

---

## Success Metrics

### Discovery
- App suggestion impressions per week
- Suggestion-to-engagement rate
- Query categories triggering suggestions

### Engagement
- Quote starts from ChatGPT
- Quote completion rate
- Average session duration

### Conversion
- Bind rate (vs. web flows)
- Premium per policy
- Cost per acquisition

### Reach
- Unique users per week
- Repeat usage rate
- Geographic distribution

---

## Open Questions

### Partnership & Access
1. Do we need formal OpenAI partnership, or can we ship via public MCP connector?
2. What's the approval process and timeline?
3. Are there volume commitments or revenue share terms?

### Compliance & Legal
4. State-by-state licensing implications for AI-assisted sales?
5. Disclosure requirements for AI-mediated transactions?
6. Data handling: what does OpenAI retain from conversations?

### Carrier Relationships
7. Do carrier partners need to approve this distribution channel?
8. How does this affect existing distribution agreements?
9. Commission structure for ChatGPT-originated policies?

### Branding & Positioning
10. Sure-branded vs. carrier-branded vs. neutral?
11. How do we handle multi-carrier quoting in conversation UX?
12. Attribution and tracking across conversation sessions?

---

## Risks & Mitigations

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| Compliance blockers | Medium | High | Legal review before public launch; internal testing first |
| Low discovery/distribution | Medium | Medium | Optimize tool descriptions; monitor suggestion algorithm changes |
| Poor conversion vs. web | Medium | Medium | A/B test widget UX; iterate on conversation flow |
| Carrier pushback | Low | High | Early carrier communication; position as incremental channel |
| OpenAI platform changes | Medium | Medium | Abstract MCP layer; monitor platform announcements |

---

## Resource Requirements

### Phase 1 Estimate

| Role | Effort |
|------|--------|
| Engineering (MCP server + widget) | 2-3 weeks |
| Design (widget UX) | 1 week |
| PM (spec + coordination) | Ongoing |
| Legal/Compliance | Review cycle |

**Total**: Small team, fast iteration. No major infrastructure investment.

### Dependencies
- Sure Connect API access
- ChatGPT app access (Chris exploring)
- Compliance sign-off

---

## Recommendation

**Start Phase 1 immediately.**

The technical lift is low, the strategic alignment is high, and the window for first-mover advantage is open. Wayne's instinct is right: good enough beats perfect here.

### Immediate Next Steps

1. **Chris**: Confirm ChatGPT app access path and timeline
2. **Jason**: Draft Phase 1 product brief with detailed scenarios
3. **Engineering**: Scaffold MCP server structure, identify Sure Connect API gaps
4. **Legal**: Initiate compliance review for AI-assisted insurance sales

---

## Appendix

### References
- [Lenny's Newsletter: ChatGPT Apps Distribution](https://www.lennysnewsletter.com/p/chatgpt-apps-are-about-to-be-the)
- [Sure llms.txt](https://www.sureapp.com/llms.txt)
- [OpenAI MCP Documentation](https://platform.openai.com/docs)

### Related Internal Documents
- Sure Connect API Documentation
- Embedded Distribution Strategy
- Carrier Partner Agreements
