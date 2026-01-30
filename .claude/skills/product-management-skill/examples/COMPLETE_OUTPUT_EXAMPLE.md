# Complete Output Example

This file shows exactly how the final product brief and scenarios should be formatted when created.

---

# Multi-Tenant Policy API Performance Enhancement Product Brief

**Created by**: Gabe Martinez  
**Status**: Not Started  
**Planned Quarter**: Q2 2025  
**Objective**: Partner enablement

## Problem Statement

**What problem are we solving?**

Sure Platform's facts endpoint currently takes 8-12 seconds to respond for policies with 50+ tenants, and because of this, partners like TLL experience timeout errors and application flow abandonment during policy creation.

## Business Impact

TLL reports approximately 15-20% abandonment rate on large property applications due to API performance issues. This affects their ability to process high-value policies efficiently. Competitors like RentCover and Assurant offer sub-2-second response times for similar use cases, putting Sure Platform at a competitive disadvantage when pursuing large property management partners.

## Why Now?

TLL has prioritized expansion into large multi-unit properties (50+ units) and requires improved API performance to support their Q3 2025 growth targets. Without this improvement, they may need to evaluate alternative platforms for this market segment.

## Impacted Partners/Clients

TLL (The Lifetime Lettings), Canopy, and other property management partners processing large multi-unit properties.

### Partner/Client Use Case Impact

**TLL (The Lifetime Lettings)**
- Brief description of how they encounter this problem: When creating policies for properties with 50+ tenants, their facts endpoint calls timeout after 8-12 seconds, causing their application flow to fail
- Specific impact to this partner: Estimated 15-20% abandonment rate on large property applications, representing significant lost revenue and poor customer experience

**Canopy**
- Brief description of how they encounter this problem: Large property managers using their platform experience slow policy updates when managing tenant changes across multiple units
- Specific impact to this partner: Customer complaints about platform performance and increased support burden

## Solution Overview

- Optimize facts endpoint to achieve sub-2-second response times for policies with up to 100 tenants
- Implement query optimization and caching strategies for tenant data retrieval
- Add pagination support for tenant lists in facts endpoint responses
- Provide performance monitoring and alerting for endpoint response times
- Create database indexes for frequently accessed tenant-related queries

## Scope Definition

### In Scope:
- Facts endpoint performance optimization for policies with 50-100 tenants
- Query optimization and caching for tenant data
- Pagination support in facts endpoint
- Performance monitoring and alerting infrastructure
- Database indexing for tenant queries

### Out of Scope:
- Visual configuration interface for caching parameters (future phase)
- Support for policies with 100+ tenants (future consideration)
- Facts endpoint optimization for other entity types beyond tenants
- Migration of existing historical data to optimized structure

## Success Metrics

| Metric | Definition | Business Impact | Measurement Approach |
|--------|-----------|----------------|---------------------|
| Facts endpoint P95 response time | 95th percentile response time for policies with 50+ tenants | Directly reduces abandonment rate and improves partner satisfaction | Application performance monitoring (APM) with 50+ tenant policy samples |
| Partner-reported timeout errors | Number of timeout errors reported by TLL and other partners monthly | Indicates real-world improvement in reliability | Partner support ticket analysis and automated error reporting |

## Dependencies & Prerequisites

- Database team approval for index changes on tenant tables
- Infrastructure team capacity for implementing caching layer
- APM tooling setup for response time monitoring
- Coordination with Phoenix team on Config Driven Forms optimization

## User Scenarios

See linked scenarios in database:
1. Create multi-tenant policy with optimized performance
2. Retrieve policy facts with large tenant count
3. Monitor API performance metrics

## Design Considerations

**UX Considerations**: No direct UI changes required. Backend performance improvements will be transparent to end users.

**Figma Link**: N/A - No UI components

## Technical Implementation

Implement query optimization using database indexes on tenant relationships, add Redis caching layer for frequently accessed tenant data, and implement pagination in facts endpoint response structure. Full details in RFC.

**RFC Link**: [Link to RFC-2025-001-Facts-Endpoint-Optimization]

---

# Scenario: Create Multi-Tenant Policy

**Scenario #**: 1

**When the user...** needs to create a renters insurance policy covering multiple tenants through the API

**They want to...** submit all tenant information in a single API call and receive a timely response

**So they can...** complete policy creation efficiently without timeout errors or application flow disruption

## Scenario Details

**User Persona**: Partner Integration Engineer at TLL

**Context**: Partner is building an automated policy creation flow for their property management platform. They need to create policies for properties with varying numbers of tenants (ranging from 5 to 75 tenants per property) and currently experience timeout issues with the facts endpoint when tenant count exceeds 50. The API call is made as part of their policy application workflow, and timeouts cause the entire application process to fail.

**Functional Need**: 
- Make API call to create policy with complete tenant data
- Receive response within reasonable time frame (under 3 seconds)
- Handle policies with up to 75 tenants without timeouts
- Get confirmation that all tenant records were created successfully

**Emotional Need**: 
- Confidence that the API will respond reliably
- Assurance that large policies won't fail due to performance issues
- Trust in the platform to handle their scale requirements

**Current Approach**: Currently using the facts endpoint with all tenant data in a single payload, which works for smaller properties but times out for 50+ tenants. Some partners have implemented retry logic or batch processing as workarounds, adding complexity to their integration.

**Pain Points**: 
- Timeout errors for policies with 50+ tenants (8-12 second response times)
- Inconsistent performance makes it difficult to set appropriate timeout values
- Lack of visibility into why some requests are slower than others
- No guidance on optimal request structure for large tenant counts

## Acceptance Criteria

**AC1:**
- Given a policy creation request with 50 tenants
- And the facts endpoint is called
- When the API processes the request
- Then response time is under 2 seconds
- And all 50 tenant records are created successfully
- And the response includes confirmation of all created tenant IDs

**AC2:**
- Given a policy creation request with varying tenant counts (such as 5 tenants, 25 tenants, 50 tenants, 75 tenants)
- When the facts endpoint is called
- Then response time scales linearly and remains under 3 seconds for all cases
- And no timeout errors occur
- And all tenant data is persisted correctly

**AC3:**
- Given a policy creation request with 75 tenants
- And the request includes complex tenant data (name, contact info, background check status, guarantor relationships)
- When the facts endpoint is called
- Then response time is under 3 seconds
- And all tenant data including relationships is stored correctly
- And the response includes all tenant IDs for reference

**AC4:**
- Given a failed policy creation request due to validation errors
- When the facts endpoint returns an error response
- Then the error response is returned within 1 second
- And the error clearly identifies which tenant record(s) caused the failure
- And no partial data is persisted (full rollback)

---

# Scenario: Retrieve Policy Facts

**Scenario #**: 2

**When the user...** needs to retrieve complete policy information including all tenant details via the facts endpoint

**They want to...** receive the full policy data including all tenants in a single response within acceptable time limits

**So they can...** display policy information in their application or process policy updates efficiently

## Scenario Details

**User Persona**: Partner Customer Service Representative

**Context**: Customer service team at TLL needs to retrieve policy information to answer customer questions or process policy changes. They query the facts endpoint through their internal admin portal to get complete policy details including all tenant information. For properties with 50+ tenants, the current response time of 8-12 seconds creates a poor user experience and makes it difficult to handle customer inquiries efficiently.

**Functional Need**:
- Query facts endpoint with policy ID
- Receive complete policy data including all tenant records
- Display information to customer service representative within reasonable time
- Support pagination if tenant list is very large

**Emotional Need**:
- Not frustrated by slow system response times
- Confident in ability to quickly access needed information
- Professional experience when serving customers

**Current Approach**: Customer service representatives query the facts endpoint and wait for full response. For large policies, they often experience 8-12 second wait times, leading to awkward silences during customer calls or having to call customers back after retrieving information.

**Pain Points**:
- Long wait times (8-12 seconds) for policies with 50+ tenants
- No loading indicators or progress feedback during wait
- Unable to retrieve partial data (must wait for complete response)
- Impacts customer satisfaction during support interactions

## Acceptance Criteria

**AC1:**
- Given a policy with 50 tenants
- When the facts endpoint is queried with the policy ID
- Then response time is under 2 seconds
- And the response includes all 50 tenant records with complete data
- And tenant data is formatted consistently with single-tenant policies

**AC2:**
- Given a policy with varying tenant counts (such as 10 tenants, 30 tenants, 50 tenants, 75 tenants)
- When the facts endpoint is queried
- Then response time is under 3 seconds for all tenant counts
- And all tenant data is included in the response
- And data accuracy is maintained across all tenant records

**AC3:**
- Given a policy with 75+ tenants
- When the facts endpoint is queried with pagination parameters
- Then the first page response is returned within 1 second
- And the response includes pagination metadata (total count, page size, next page indicator)
- And subsequent pages can be retrieved with consistent performance

**AC4:**
- Given multiple concurrent facts endpoint requests for large policies
- When the API handles requests from multiple partners simultaneously
- Then each request completes within 3 seconds
- And performance remains consistent under concurrent load
- And no degradation occurs for smaller policy requests
