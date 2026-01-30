# PSV Configurable Policy Facts

Pod(s): Phoenix (https://www.notion.so/Phoenix-25eea7fe8f64486e92ccf00cd72c3155?pvs=21)
Created by: Jason Nguyen
Status: Paused in Development
Products: Standardized Policy Lifecycle (https://www.notion.so/Standardized-Policy-Lifecycle-e39670c374654efba59cfdd938eeb23f?pvs=21)
Timing: Now
Start (event log): January 5, 2026
End (event log): January 30, 2026
Weeks: 3
Event log entries (impacted): Dev started (https://www.notion.so/Dev-started-2e0fcd76228080918c0ae620dbf70654?pvs=21)
Partner enablement: TLL

## Problem Statement

### What problem are we solving?

Partners building insurance products with high-volume entities (thousands of tenants on rental policies, thousands of inventory items on commercial policies) experience unacceptable API performance when retrieving hydrated policy data. 

The hydrated policy endpoint currently returns all related entities (parties, insurable objects, etc.) in full detail, resulting in response times that exceed acceptable thresholds when policies contain thousands of entities. 

TLL's rental insurance product expects policies with thousands of enrolled tenants, making the current hydrated policy approach technically infeasible. This performance constraint blocks partner adoption and limits the platform's ability to support commercial insurance.

### Business Impact

The current hydrated policy implementation creates a hard technical ceiling on the types of insurance products the platform can support. Without this capability, the platform cannot compete for commercial insurance programs or any use case involving high-volume entities. 

From the TLL background doc: [Tenant Legal Liability (TLL) Overview & Background](https://www.notion.so/Tenant-Legal-Liability-TLL-Overview-Background-286fcd762280805cb431e3da88f6ab21?pvs=21)

- Unlocks distribution via Sure Connect and Canopy PMS partners, creating new PMC/PMS revenue-sharing opportunities.
- Drives predictable, recurring revenue through per-unit monthly premiums with simple, portfolio-wide enrollment and reconciliation.
- Strengthens landlord and PMS partnerships by guaranteeing blanket liability coverage and simplifying compliance via Sure Verify.
- Reduces administrative overhead for PMCs by automating monitoring, enrollment for non-compliance, and removals upon proof of coverage.
- Differentiates our platform in commercial-style, high-entity-count programs by offering a frictionless compliance path and centralized administration.

### Why Now?

TLL is the confirmed launch partner requiring this capability immediately. Requirements with TLL are finalized and the team is ready to begin product configuration. 

The hydrated policy performance issue is a blocking constraint for TLL’s launch. In parallel, the platform is expanding into commercial insurance products (e.g., BOP) that will face similar scale, so this is foundational for future product expansion.

### Impacted Partners/Clients

| Partner/Client | Use Case | Impact |
| --- | --- | --- |
| Amtrust TLL (Tenant Liability) | Rental insurance product with thousands of enrolled tenants per property policy | Cannot launch product due to hydrated policy API response times exceeding acceptable thresholds when retrieving policies with high tenant counts |

---

## Solution Overview

Introduce a facts system that provides aggregate information about policy entities while excluding detailed entity data from the hydrated policy response.

- Backend facts framework that computes and caches aggregate data about policy entities
- Configuration system in PSV allowing products to specify which entity types to aggregate rather than return in detail
    - Admin Portal interface to manage facts configuration
- Computed facts returned alongside policy data in the hydrated policy response
- Initial support for party role aggregations with an extensible architecture for other entities: i.e. Insurable Objects
- PSV-configurable control to exclude detailed parties from hydrated responses when facts are enabled, with a longer-term option to include both

### Scope Definition

**In Scope:**

- Dolphin and SureDTO updates to carry facts in payloads and consume them downstream
- Hierarchical nested bulk add/remove for properties and cascading unenrollment of associated tenants (CDF workflows)
- Backend facts computation framework integrated with hydrated policy serializer
- Configuration data model in PSV for defining facts
- UI in Admin Portal - PSV configuration section for managing facts settings
- Party role aggregation facts (count of parties by role)
- Exclusion of specified party roles from detailed hydrated policy response
- Facts appearing in hydrated policy API response structure

**Out of Scope:**

- Insurable object aggregation facts (future enhancement)
- Complex aggregation queries beyond counts (future enhancement)
- Custom fact queries or expressions (future enhancement)
- Real-time fact computation (initial implementation may use cached or pre-computed values)

### Success Metrics

| Metric | Definition | Business Impact | Measurement Approach |
| --- | --- | --- | --- |
| API Response Time | Hydrated policy endpoint response time for policies with 1000+ entities | Enables TLL launch and commercial insurance product viability | Monitor API response times in production, target <500ms for policies with excluded entities |
| Facts Configuration Adoption | Number of products using facts configuration | Validates solution applicability across product portfolio | Track PSV configurations with facts enabled |

---

## Open Questions

1. If we needed to pull data (like tenant details), but the "Count" boolean is ON, could we do so else where in the system? (assuming the hydrated response would return a count instead of tenant details)
    1. yes, we'd have to make separate calls but not a limitation by any means. We're just not exposing those details in the hydrated response like we typically would.
2. Any particular reason we felt we needed to make this admin configurable instead of making it a query param on the api end-point? e.g. like the api would always have count available and the api query would just ask specifically for count.
    1. It's internal, and downstream systems are expecting the response in a particular way. Moreover, they're not *calling* the endpoint, but accessing it when we emit an event/message
3. What specific aggregations should facts support beyond simple counts? For example, grouped by enrollment duration, date ranges, status
4. Should facts computation happen real-time or use pre-computed or cached values?
5. What is the performance target for fact computation itself?
6. How should facts configuration interact with existing PSV validation rules?
7. What segmentation/permissioning rules are needed so the right policy slices are visible in CDF workflows and admin?
8. For MTAs at scale, what filtering rules should workflows use to avoid returning all entities (e.g., show only items added/changed in this MTA)?
9. What is the notification strategy in Dolphin to suppress duplicate or high-volume emails for batch MTAs, and what schema changes are required?
10. It's not clear whether what the current response time is for 100 vs. 1000 vs 5000 entities. Also, what is the target response time.
    1. @Kit Chou : I agree that we should eventually test the effectiveness.
11. Does TLL ever need individual tenant data or will it always just be aggregates/counts? Not clear what TLL actually needs to see
    1. Asking because if it was just aggregates/counts the team should just optimize the endpoint rather than create an entire workspace to manage now
12. Its not clear what has been already done to optimize the serializer?
    1. Query optimization, indexing, selective loading, caching...
13. Should these "Entity aggregations" be configurable only at the product level and not at the locale + distributing partner level like all the other PSV configs? (ex. TLL expects high volume, only wants count but another partner has low-volume and wants full details)
    1. If facts is **product-level configuration only**, you're forcing *all* partners on that product to use the same aggregated response, even if only one partner has the scale problem.
        
        @Kit Chou : I think the addition to locale and distro-partner will resolve this. 
        

Basically, theres something about this that feels like the API should solve instead with scoping and filtering:

- High-volume partner: uses pagination, requests summaries
- Low-volume partner: requests full hydration
- Same API, same product, different client usage patterns

### Dependencies & Prerequisites

- Surecraft Core PSV infrastructure exists for configuration storage
- DB Flattening project needs to be completed alongside this
- Hydrated policy serializer can be extended to support conditional entity exclusion
- Admin Portal PSV configuration section can accommodate new facts UI
- CDF performance optimization work (in progress) provides baseline improvements

---

## User Scenarios

Each scenario should capture what users are trying to accomplish in their context, not just what they need to do with our product.

[User Scenarios](PSV%20Configurable%20Policy%20Facts/User%20Scenarios%202aafcd76228081f48e19d18bbb99601f.csv)

---

## Design Considerations

**UX Considerations:**

- New "Facts Configuration" section within PSV configuration in Admin Portal
- Clear visual indicators for which party roles are excluded vs included in detailed response
- Intuitive interface for selecting aggregation types with future extensibility
- Validation feedback that prevents invalid configurations

**V0 Proto**

https://v0.app/chat/policy-duration-ui-peAYuME3qQC?b=v0-preview-b_DFhJk96kn7g&f=1&path=%2F

***Example, not-final, Illustration:***

- This screenshot shows the **PSV configuration screen** where the **Facts Tab** will allow for (1) **Exclusion** for a party role to receive a detailed response within the hydrated response & (2) returning the total number of parties within this role within the hydrated response.

![Screenshot 2025-12-11 at 2.49.41 PM.png](PSV%20Configurable%20Policy%20Facts/Screenshot_2025-12-11_at_2.49.41_PM.png)

Final Designs: https://www.figma.com/design/Op75IdHQXa9jG9mjGax6cn/Entity-Aggregates-%E2%80%93-PSV?node-id=921-9687&t=pJ5FDdoJSoGgE4wo-0

---

## Technical Implementation

The solution introduces a facts framework within Surecraft Core that computes aggregate data about policy entities. Configuration stored in PSV defines which entity types to aggregate. The hydrated policy serializer checks configuration and conditionally excludes detailed entities while including computed facts. Initial implementation supports party role aggregations with architecture extensible to insurable objects.

**RFC Link:** TBD

---

## Notes

- Initial hard-coded support for count aggregations is acceptable for MVP with a clear path to additional aggregation types
- Facts approach, real-time vs cached, to be determined during technical refinement
- PSV table structure may need expansion to support fact query expressions in future iterations
- Consider bulk party creation performance improvements as related work

[Deliverables tracker](PSV%20Configurable%20Policy%20Facts/Deliverables%20tracker%202aafcd762280813f9cc8fff3b5d4c146.csv)

## Resource Links

- Shortcut Epic Link
    - https://app.shortcut.com/sure/epic/450585/psv-configurable-policy-facts?cf_workflow=500092810&ct_workflow=all&group_by=none&hide_subtasks=false
- Additional documentation
    
    [Design Discovery](https://www.notion.so/Design-Discovery-2c7fcd762280809eba66d0b1764c5af1?pvs=21)
    
    [Engineering Discovery](https://www.notion.so/Engineering-Discovery-2e0fcd76228080349636e9b78b2a6098?pvs=21)
    

---