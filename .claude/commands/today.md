# Daily Standup

Generate my daily standup by checking across all my PM data sources.

## Step 0: Load User Profile

First, read `.claude/user-profile.json` to get the user's Shortcut username, pod, and domains.

**If the file doesn't exist:**
- Tell the user: "I don't have your profile yet. Let's set it up so I can personalize your standup."
- Immediately run the onboarding flow (ask name, role, pod, Shortcut username, domains)
- Save to `.claude/user-profile.json`
- Then continue with the standup

## Step 1: My Shortcut Stories

Query assigned stories using the Shortcut username from user-profile.json:

```
Use mcp__shortcut__stories-search with:
- owner: [shortcut_username from profile, e.g. "@jnguyen"]
- isDone: false
```

Group by workflow state (In Progress vs Backlog/Ready).

## Step 2: Grapefruit Projects (In-Flight)

Query projects currently in progress:

```
Use mcp__notion__notion-query-data-sources with:
- data_source_url: collection://d275e1ec-d53a-4a79-b820-c0117e6019ef
- Query for Status IN ('In Discovery', 'In Development', 'In UAT', 'Ready for Launch')
- Select: Project Brief, Status, Pod(s), Timing
```

Group by Status. Show what's actively being worked on.

## Step 3: Event Log (Recent Activity)

Check for notable project events in the last 14 days:

```
Use mcp__notion__notion-query-data-sources with:
- data_source_url: collection://06ea81f7-6172-4446-8739-244fc64a16af
- Query for Created time >= 14 days ago
- Order by Created time DESC
- Select: Description, Impacted Project, New target delivery date
```

Highlight any schedule changes or blockers.

## Step 4: Recent Feature Request Activity

Check what's been updated in the feature request database recently:

```
Use mcp__notion__notion-query-data-sources with:
- data_source_url: collection://212fcd76-2280-80f2-9f86-000bef576561
- Query for items updated in the last 7 days, ordered by update date
```

Highlight any high-impact items that are unroadmapped. If user profile has domains, prioritize showing items in those domains first.

## Step 5: Partner Requirements (Stork)

Check for recent partner activity. Run multiple searches by active partner name (do NOT use the `updated_after` filter as it doesn't work reliably with semantic search):

```
Run these searches in parallel:
- mcp__stork__search with query: "Jewelers Mutual"
- mcp__stork__search with query: "Accelerant"
- mcp__stork__search with query: "Zillow"
- mcp__stork__search with query: "Canopy AmTrust"
```

From each search result, filter to items where `updated_at` is within the last 7 days by checking the date in the response.

For tickets/items updated recently, use `mcp__stork__get_ticket_context` or `mcp__stork__get_item_context` to get full details on the most relevant ones (limit to 3-5 total).

Summarize:
- Tickets/items actively worked in the last 7 days
- Group by organization/partner
- Note status (open vs closed) and priority

## Step 6: Brief Status

Check the `briefs/` folder for any markdown files. List them with their status if discernible from content.

## Step 7: Competitive Intel

Run a quick competitive analysis using the competitive-analyzer-skill. Use web search to check for recent news (last 7 days) on:
- Insurtech competitors: Guidewire, Duck Creek, Majesco, Socotra
- Partner signals: Canopy, Jewelers Mutual, AmTrust news
- Industry trends: insurtech funding, policy admin system news

Keep it to 3-5 most relevant items. Skip if nothing notable.

## Step 8: Synthesize

Present a summary in this format:

```
## Today's Focus

### In Progress (Shortcut)
- [Story name] - [workflow state] - [link if available]

### Grapefruit Projects
- [Project] - [Status] - [Pod]

### Recent Events
- [Date]: [Description] - [Impact on project]

### Backlog Ready to Pick Up
- [Story name] - [priority/estimate if available]

### Feature Requests to Review
- [Title] - [Impact] - [Partner] - updated [when]

### Partner Requirements (Stork)
- [Ticket/Item] - [Organization] - [Summary] - updated [when]

### Briefs in Progress
- [Brief name] - [status]

### Competitive Intel
- [Item] - [Why it matters]

### Suggested Priority
Based on what's in progress and what's high-impact, here's what I'd focus on today:
1. ...
2. ...
3. ...
```

Keep the output concise. I want a quick scan, not a wall of text.
