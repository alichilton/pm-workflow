# Feature Request Analyzer Skill

## Purpose
Analyze the Grapefruit Feature Request dashboard in Notion to identify patterns, high-value opportunities, and prioritization insights.

## User Profile
If `.claude/user-profile.json` exists, read it to personalize the analysis:
- **domains**: Highlight items in the user's domains first
- **pod**: Show pod workload for the user's pod prominently

## Activation
- User asks to "analyze feature requests"
- User asks about "prioritization" or "what should we work on"
- User asks to "review the backlog"

## Data Source
- **Database**: Feature Requests
- **Notion URL**: https://www.notion.so/sure/212fcd762280808c85b1f0caaa55feb3
- **Data Source ID**: `collection://212fcd76-2280-80f2-9f86-000bef576561`

## Database Schema

| Property | Type | Values |
|----------|------|--------|
| Title | title | Free text |
| Impact | select | High, Medium, Low |
| Status | status | Not started, In progress, Done |
| Domain | multi_select | Documents, Connect, Offering, Product Definition, Rater, CRM, Policy, Emails, Locales, Company, Reporting |
| Partner Requested | multi_select | Canopy, Connect, Chubb, Amtrust, Mutual of Omaha, Mastercard, Internal, Jewelers Mutual, Toyota, Zillow |
| Pod | multi_select | Dolphin, Finansure, Phoenix, Raven, Kiwi |
| Roadmapped? | checkbox | Yes/No |
| Use Case / Problem Statement | text | Free text |
| Submission Date | created_time | Auto |
| Submitted By | created_by | Auto |

## Analysis Workflow

### Step 1: Pull Current Data
Query open items (Status != 'Done'):

```sql
SELECT Title, "Partner Requested", Domain, Impact, Status, Pod, "Roadmapped?", "Use Case / Problem Statement"
FROM "collection://212fcd76-2280-80f2-9f86-000bef576561"
WHERE Status != 'Done'
```

### Step 2: Run Standard Analyses

Always produce these views:

#### A. Overview Stats
- Total open requests
- Roadmapped count and percentage
- Unassigned to pod count and percentage

#### B. High-Impact by Domain
Count requests grouped by Domain and Impact. Identify which domains have the most high-impact items.

```sql
SELECT Domain, Impact, COUNT(*) as count
FROM "collection://212fcd76-2280-80f2-9f86-000bef576561"
WHERE Status != 'Done'
GROUP BY Domain, Impact
```

#### C. Partner Request Volume
Identify which partners are requesting the most, and their impact distribution.

```sql
SELECT "Partner Requested", COUNT(*) as request_count,
  SUM(CASE WHEN Impact = 'High' THEN 1 ELSE 0 END) as high_impact,
  SUM(CASE WHEN Impact = 'Medium' THEN 1 ELSE 0 END) as medium_impact
FROM "collection://212fcd76-2280-80f2-9f86-000bef576561"
WHERE Status != 'Done' AND "Partner Requested" IS NOT NULL
GROUP BY "Partner Requested"
ORDER BY request_count DESC
```

#### D. Multi-Partner Requests (Highest Leverage)
Find items requested by multiple partners—these have highest ROI.

```sql
SELECT Title, "Partner Requested", Impact, Domain, "Roadmapped?", Pod
FROM "collection://212fcd76-2280-80f2-9f86-000bef576561"
WHERE Status != 'Done' AND "Partner Requested" LIKE '%,%'
ORDER BY Impact DESC
```

#### E. Unroadmapped High-Impact (Quick Win Candidates)
High-impact items not yet on roadmap—potential quick wins or gaps.

```sql
SELECT Title, "Partner Requested", Impact, Domain, Pod
FROM "collection://212fcd76-2280-80f2-9f86-000bef576561"
WHERE Status != 'Done' AND Impact = 'High' AND "Roadmapped?" = '__NO__'
```

#### F. Pod Workload Distribution
Understand team capacity and backlog distribution.

```sql
SELECT Pod, Impact, COUNT(*) as count
FROM "collection://212fcd76-2280-80f2-9f86-000bef576561"
WHERE Status != 'Done' AND Pod IS NOT NULL
GROUP BY Pod, Impact
```

### Step 3: Synthesize Findings

After running queries, produce:

1. **Key Patterns**: What themes emerge? Which domains are overloaded? Which partners are underserved?

2. **Top Recommendations**:
   - Immediate wins (high impact, unroadmapped, multi-partner)
   - Internal efficiency gains (high impact, internal requests)
   - Roadmap validation (are roadmapped items actually prioritized?)

3. **Suggested Actions**:
   - Pod assignments needed
   - Items to consider for roadmap
   - Briefs to create

## Output Format

Present findings in clear tables with markdown formatting:

```
## Feature Request Analysis

### Overview
| Metric | Count |
|--------|-------|
| Total Open | X |
| Roadmapped | X (Y%) |
| Unassigned | X (Y%) |

### High-Impact by Domain
[Table]

### Partner Volume
[Table]

### Multi-Partner Requests (Highest Leverage)
[Table]

### Unroadmapped High-Impact
[Table]

### Pod Workload
[Table]

## Key Findings
1. ...
2. ...

## Recommendations
1. ...
2. ...

## Suggested Next Steps
- ...
```

## Optional Deep Dives

If user asks, can drill into:

- **Specific domain**: "Show me all Connect requests"
- **Specific partner**: "What does Toyota need?"
- **Specific pod**: "What's on Dolphin's plate?"
- **Trends**: "What's been submitted recently?" (filter by Submission Date)
- **Stale items**: "What's been sitting untriaged?" (old submission, no pod, no roadmap)

## Integration with Other Skills

- After identifying high-value opportunities, suggest creating briefs using the **Product Management Skill**
- For items already with briefs, can link to the `briefs/` folder
