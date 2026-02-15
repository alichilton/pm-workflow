# Surecraft Platform Reference

Comprehensive reference for understanding Surecraft architecture when writing briefs and scenarios.

---

## Table of Contents
1. [Service Ownership](#service-ownership)
2. [Frontend Apps](#frontend-apps)
3. [Policy Lifecycle & States](#policy-lifecycle--states)
4. [Product Configuration Hierarchy](#product-configuration-hierarchy)
5. [Data Models](#data-models)
6. [API Endpoints](#api-endpoints)
7. [Event-Driven Communication](#event-driven-communication)
8. [Multi-Tenant Architecture](#multi-tenant-architecture)
9. [Version Management (PCVs)](#version-management-pcvs)
10. [Third-Party Integrations](#third-party-integrations)
11. [What's Configurable vs Fixed](#whats-configurable-vs-fixed)
12. [Debugging Quick Reference](#debugging-quick-reference)

---

## Service Ownership

| Service | Owns | Key Responsibilities |
|---------|------|---------------------|
| **surecraft-core** | Policy lifecycle | Quote, bind, endorse, cancel, renew, reinstate, lapse. Central data store for policies, accounts, parties, coverages. |
| **product-configuration** | Product definitions | Coverages, deductibles, coinsurance, offerings, plans, locales, assessments. Source of truth for how products are structured. |
| **rating-calculator** | Premium pricing | ROC (Rate Order Calculator) engine. Factors, mappings, rules, formulas, lookup tables. Low-code builder interface. |
| **document-center** | PDF generation | Policy docs, endorsement docs, cancellation notices. Immutable design (same inputs = same output per version). |
| **comms-center** | Communications | Email delivery (Postmark), webhooks to partners. Jinja2 HTML templates. AI-assisted template generation via AWS Bedrock. |
| **billing-service** | Billing | Billing accounts, payment plans, bills, account management. Event-sourced architecture. |
| **payment-service** | Payment processing | Abstracts Stripe, Checkout.com, Column (ACH). Payment facilitation, sub-merchants, refunds. |
| **claims** | Claims lifecycle | Claim submission, form validation, document uploads. Auto-generates 8-char claim numbers. |
| **sured-party-integrations** | Third-party data | Verisk PPC, 360 Value, Precisely, TransUnion. Async enrichment via RabbitMQ. |
| **surelock** | Authentication | JWT tokens, OAuth2, magic links, user permissions. WASM plugin validates all requests. |
| **orchestrasure** | Version routing | Product Configuration Versions (PCVs). WASM plugin injects version headers into requests. |
| **unleash** | Feature flags | Per-shard feature flag management. Gradual rollouts, kill switches. |

---

## Frontend Apps

| App | Stack | Purpose | Users |
|-----|-------|---------|-------|
| **surecraft-apps/webapps** | Next.js 16 | Quote/purchase flows (whitelabel) | Customers |
| **surecraft-apps/crm** | Next.js 16 | Policy/customer/billing management | Agents, internal |
| **surecraft-apps/sculpt** | Vite + TanStack | Product config/workflow editor with AI | Admins |
| **surecraft-apps/product-viewer** | React | Product viewing/comparison | Internal |
| **surecraft-apps/embed-workflow** | React | Embeddable workflow component | Partners |
| **surecraft-admin-portal** | React 17 + Vite | Raters, docs, email/webhook config | Admins |

### Sculpt Details
- **Purpose**: Visual product configuration and workflow editing
- **AI Integration**: AWS Bedrock (Claude) for template generation, configuration suggestions
- **Calls**: product-configuration, rating-calculator, document-center, surelock

### CRM Details
- **Views**: Policies, customers/parties, billing accounts, claims
- **Actions**: Bind, renew, cancel, reinstate, endorsements, payment processing, document viewing
- **Calls**: surecraft-core, billing-service, payment-service, claims, document-center, surelock

### Admin Portal Details
- **Manages**: Rating engine (ROC), document templates, email templates, webhook configs
- **Calls**: rating-calculator, document-center, comms-center, product-configuration

---

## Policy Lifecycle & States

```
UNBOUND (new quote/application)
    │
    ├─→ IN_FORCE (successfully bound/issued)
    │     ├─→ RENEWAL (annual renewal pending)
    │     │     ├─→ IN_FORCE (renewed)
    │     │     └─→ LAPSED (renewal not purchased)
    │     ├─→ CANCELLED (customer or company initiated)
    │     ├─→ CANCELLED_FOR_NONPAYMENT
    │     └─→ EXPIRED (natural expiration)
    │
    ├─→ DECLINED (underwriting rejection)
    │
    └─→ ABANDONED (quote timeout)
```

### State Transition Triggers
| Transition | Trigger | Downstream Effects |
|------------|---------|-------------------|
| UNBOUND → IN_FORCE | Payment authorized + binding | Document generation, billing account creation, welcome email |
| IN_FORCE → CANCELLED | Cancellation request | Cancellation notice, pro-rata refund calculation, billing adjustment |
| IN_FORCE → RENEWAL | Approaching expiration | Renewal notice, new premium calculation |
| RENEWAL → IN_FORCE | Renewal payment | New policy term docs, billing continuation |
| IN_FORCE → LAPSED | Non-payment grace period expired | Lapse notice, billing closure |

---

## Product Configuration Hierarchy

Products use a **cascading configuration system** where lower levels override higher:

```
PRODUCT (global definition)
    └─→ OFFERING (sellable variant per partner/channel)
          └─→ PLAN (pricing tier within offering)
                └─→ LOCALE (state/region-specific rules)
                      └─→ DISTRIBUTION PARTNER (partner customizations)
                            └─→ COMPANY (tenant-specific)
```

### What Each Level Controls

| Level | Controls | Examples |
|-------|----------|----------|
| **Product** | Base coverage definitions, core underwriting rules | "Renters Insurance" with liability, personal property coverages |
| **Offering** | Sellable variant, offering code, target shards | "Renters-Zillow-Standard" vs "Renters-Chubb-Premium" |
| **Plan** | Pricing tier, rate tables | Bronze/Silver/Gold tiers with different premiums |
| **Locale** | State-specific limits, regulatory requirements | California vs Texas deductible minimums |
| **Distribution Partner** | Partner-specific pricing modifiers, custom forms | Zillow-specific enrollment flow |
| **Company** | Tenant-specific billing rules, branding | Custom email templates per tenant |

### Key Concepts

**Product**: Master insurance offering definition (e.g., "Tenant Liability Insurance")

**Offering**: Specific sellable variant with unique offering code. One product can have multiple offerings for different partners/channels.

**Plan**: Pricing tier within an offering (e.g., "Basic", "Standard", "Premium")

**Coverage**: Individual insurable protection (e.g., "Liability Limit", "Medical Payments")

**Coverage Group**: Logical bundle of related coverages

**Assessment**: Underwriting question/rule that affects pricing or eligibility

---

## Data Models

### Policy
| Field | Type | Description |
|-------|------|-------------|
| id | UUID | Unique identifier |
| account_id | UUID | Parent account |
| product_id | UUID | Product definition |
| offering_code | string | Specific offering variant |
| state | enum | Lifecycle state (UNBOUND, IN_FORCE, etc.) |
| effective_date | date | Coverage start |
| expiration_date | date | Coverage end |
| premium | decimal | Total premium amount |
| created_at | timestamp | Creation time |
| updated_at | timestamp | Last modification |

### Party
| Field | Type | Description |
|-------|------|-------------|
| id | UUID | Unique identifier |
| policy_id | UUID | Associated policy |
| type | enum | named_insured, agent, broker, claimant |
| first_name | string | First name |
| last_name | string | Last name |
| email | string | Email address |
| phone | string | Phone number |
| address | object | Full address |

### Coverage
| Field | Type | Description |
|-------|------|-------------|
| id | UUID | Unique identifier |
| policy_id | UUID | Associated policy |
| coverage_type | string | Coverage definition code |
| limit | decimal | Coverage limit amount |
| deductible | decimal | Deductible amount |
| premium | decimal | Coverage-specific premium |

### Account
| Field | Type | Description |
|-------|------|-------------|
| id | UUID | Unique identifier |
| name | string | Account/organization name |
| billing_address | object | Billing address |
| policies | array | Associated policies |

### Quote
- Transient object for quote-to-bind journey
- Contains pricing, coverage selections, party data
- Converts to Policy on successful binding

---

## API Endpoints

### surecraft-core
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/api/v1/policies` | GET, POST | List/create policies |
| `/api/v1/policies/{id}` | GET, PUT, PATCH | Policy CRUD |
| `/api/v1/policies/{id}/bind` | POST | Bind quote to policy |
| `/api/v1/policies/{id}/cancel` | POST | Cancel policy |
| `/api/v1/policies/{id}/renew` | POST | Initiate renewal |
| `/api/v1/accounts` | GET, POST | Account management |
| `/api/v1/parties` | GET, POST | Party/customer data |
| `/api/v1/coverages` | GET | Coverage information |
| `/api/v2/policies` | GET, POST | V2 policy APIs |

### product-configuration
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/product-configuration/products/` | GET, POST | Product definitions |
| `/product-configuration/offerings/` | GET, POST | Offering management |
| `/product-configuration/plans/` | GET, POST | Plan management |
| `/product-configuration/coverages/` | GET, POST | Coverage definitions |
| `/product-configuration/assessments/` | GET, POST | Underwriting questions |
| `/product-configuration/deductible-rules/` | GET, POST | Deductible configuration |
| `/product-configuration/locales/` | GET, POST | Locale-specific settings |

### rating-calculator
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/rating/{product_id}/rater-price/` | POST | Calculate premium |
| `/rating/{product_id}/rater/` | GET, POST, PUT | Rater CRUD |
| `/rating/{product_id}/validate/` | POST | Validate rater config |

### document-center
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/document-center/{product_id}/documents/` | GET, POST | Document operations |
| `/document-center/{product_id}/templates/` | GET, POST | Template management |
| `/document-center/{product_id}/releases/` | GET, POST | Version releases |

### comms-center
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/email-center/` | GET, POST | Email template CRUD |
| `/webhook-center/` | GET, POST | Webhook configuration |

### claims
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/claims/` | GET, POST | List/create claims |
| `/claims/{id}/` | GET, PUT | Claim details |
| `/claims/{id}/submit/` | POST | Submit claim |
| `/claims/{id}/documents/` | GET, POST | Claim documents |

### billing-service
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/plans/purchase/` | POST | Purchase billing plan |
| `/customers/create/` | POST | Create billing customer |
| `/webhooks/` | POST | Payment webhooks |

### surelock
| Endpoint | Methods | Purpose |
|----------|---------|---------|
| `/users/authenticate` | POST | User authentication |
| `/users/me` | GET | Current user info |
| `/internal/actions/whoami` | GET | Identity (Envoy plugin) |

---

## Event-Driven Communication

Services communicate via RabbitMQ `surecraft-integration` exchange:

### Events Published

| Event | Routing Key | Publisher | Consumers |
|-------|-------------|-----------|-----------|
| Policy saved | `policy.saved` | surecraft-core | document-center, comms-center |
| Policy state change | `policy.transitioned.*` | surecraft-core | billing-service, comms-center, document-center, sured-party-integrations |
| Policy bound | `policy.transitioned.in_force` | surecraft-core | billing-service (create account), document-center (generate docs) |
| Policy cancelled | `policy.transitioned.cancelled` | surecraft-core | comms-center (send notice), billing-service (refund) |
| Documents generated | `documents.generated` | document-center | comms-center (attach to email) |
| Product published | `product-definition.published` | product-configuration | rating-calculator, orchestrasure |
| Subsystem release | `subsystem.release` | Various | orchestrasure |
| Third-party data | `policy.third_party_data` | sured-party-integrations | surecraft-core |
| Claim generated | `claim.generated` | claims | comms-center |

### Event Flow Example: Policy Binding

```
1. Customer completes purchase
2. surecraft-core binds policy → publishes `policy.transitioned.in_force`
3. billing-service consumes → creates billing account + payment plan
4. document-center consumes → generates policy documents → publishes `documents.generated`
5. comms-center consumes `documents.generated` → sends welcome email with PDF attachment
```

---

## Multi-Tenant Architecture

Each insurance partner runs in an isolated **shard**:

### Active Shards
Amtrust, Canopy, Chubb, Jewelers Mutual, Mutual of Omaha, Nest, SureDemo, TrueIns, Zillow, Toyota, Mastercard, Farmers

### Shard Isolation

| Component | Isolation |
|-----------|-----------|
| Kubernetes namespace | Dedicated per shard |
| PostgreSQL | Shared cluster, separate databases |
| Redis | Shared cluster, separate keyspace |
| RabbitMQ | Shared broker, separate queues/vhosts |
| S3 buckets | Separate per service per shard |
| Feature flags | Unleash per shard |

### Request Routing

1. Request hits Istio Gateway
2. `X-surecraft-shard` header determines tenant routing
3. `X-Stage` header determines live vs test
4. VirtualService routes to shard-specific namespace

**Implication for briefs**: Always clarify if feature is partner-specific (single shard) or platform-wide (all shards).

---

## Version Management (PCVs)

**Product Configuration Version (PCV)** bundles all subsystem versions together:

### What's in a PCV
- Product definition version
- Rating engine version (ROC)
- Document templates version
- Email/comms configuration version
- Auth configuration version
- Billing rules version

### How Versioning Works

1. Admin publishes product changes in Admin Portal
2. Orchestrasure creates new PCV bundling all versions
3. `product-definition.published` event triggers downstream updates
4. On each request, Orchestrasure WASM plugin injects headers:
   - `x-product-configuration-version`
   - `x-roc-version`
   - `x-docs-version`
   - `x-auth-config-version`
   - `x-billing-config-version`

### Benefits
- Zero-downtime updates
- Rollback by reverting to previous PCV
- Canary deployments (gradual rollout)
- Same URL serves different configs based on version headers

---

## Third-Party Integrations

| Provider | Service | Data |
|----------|---------|------|
| Verisk PPC | sured-party-integrations | Fire protection class |
| 360 Value / TSV | sured-party-integrations | Property valuation |
| Precisely | sured-party-integrations | Location enrichment |
| Verisk Lightspeed | sured-party-integrations | Claims history |
| TransUnion | sured-party-integrations | Credit scores |
| Postmark | comms-center | Email delivery |
| Stripe | payment-service | Payment processing |
| Checkout.com | payment-service | Payment processing |
| Column | payment-service | ACH payments |
| AWS Bedrock | comms-center, sculpt | AI/Claude for templates |

---

## What's Configurable vs Fixed

### Configurable Per Partner
- Coverage options and limits
- Rating factors and formulas
- Premium payment terms
- Document templates
- Email templates
- Supported states/locales
- Underwriting rules (via product definitions)
- Feature flags

### Fixed (Shared Across All Partners)
- Core policy lifecycle state machine
- Policy data model structure
- API contracts/schemas
- Authorization model (RBAC)
- Billing/payment processing flow
- Claims API structure
- Event routing patterns

---

## Debugging Quick Reference

| Issue | Check |
|-------|-------|
| Policy not pricing | rating-calculator logs, x-roc-version header, lookup files in S3 |
| Documents not generating | document-center worker logs, RabbitMQ queue bindings, policy events |
| Auth failures | surelock logs, X-Surelock-V2 header presence, JWT validity |
| Emails not sending | comms-center logs, Postmark status, documents.generated event |
| 404/routing errors | sure-istio-routes VirtualService, X-surecraft-shard header |
| Version mismatch | orchestrasure logs, PCV cache, version headers in request |
| Payment failures | payment-service logs, Stripe/Checkout dashboard, billing-service events |
| Feature flag not working | unleash admin UI, shard-specific flag config, client API token |

### Log Correlation
- `@request_id` - UUID assigned at ingress, propagated across all services
- `dd.trace_id` - Datadog APM trace ID for distributed tracing
- `kube_namespace` - Maps to shard (chubb, zillow, etc.)
- `service` - Service name (platform-surecraft, surelock, etc.)
