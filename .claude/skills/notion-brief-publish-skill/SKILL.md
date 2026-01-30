# Notion Brief Publishing Skill

## Overview
This skill handles publishing approved product briefs from the `briefs/` folder to Notion with the correct structure, including inline databases for User Scenarios and Deliverables Tracker.

## When to Use This Skill
Use this skill when:
- User explicitly requests to publish a brief to Notion (e.g., "publish to Notion", "create this in Notion")
- A brief in `briefs/` folder has been approved and needs to be added to Grapefruit Projects

## Prerequisites
Before publishing, ensure:
1. Brief exists in `briefs/` folder as markdown
2. Brief content has been approved by user
3. User has confirmed:
   - **Pod assignment** (Phoenix, Kiwi, Mango, Dolphin, Raven, etc.)
   - **Product classification** (e.g., Standardized Policy Lifecycle, Config Driven Forms, Policy API)

**CRITICAL**: Always ask for Pod and Product before publishing. Do NOT proceed without this information.

## Target Database
- **Database**: Grapefruit Projects
- **Data Source URL**: `collection://d275e1ec-d53a-4a79-b820-c0117e6019ef`
- **Parent**: Grapefruit Division page

## Pod Relations Reference
When setting the Pod(s) property, use these page URLs:
- **Phoenix**: `https://www.notion.so/25eea7fe8f64486e92ccf00cd72c3155`
- **Kiwi**: `https://www.notion.so/161fcd76228081638dbefb24f371be83`
- **Mango**: Search Notion if needed
- **Dolphin**: Search Notion if needed
- **Raven**: Search Notion if needed

## Product Relations Reference
Search Notion for product pages. Common products include:
- Policy API
- Standardized Policy Lifecycle
- Config Driven Forms
- Claims

---

## Step-by-Step Publishing Workflow

### Step 1: Ask for Required Information
Before any Notion operations, ask the user:
```
Before I publish this brief to Notion, I need to confirm:
1. Which pod will own this work? (Phoenix, Kiwi, Mango, Dolphin, Raven, etc.)
2. Which product(s) does this feature fall under?
```

### Step 2: Create Page in Grapefruit Projects
```
Use notion-create-pages with:
  parent: {"type": "data_source_id", "data_source_id": "d275e1ec-d53a-4a79-b820-c0117e6019ef"}
  pages: [{
    "properties": {
      "Project Brief": "[Brief Title]",
      "Status": "Not Started"
    },
    "content": "[Brief content in Notion markdown format]"
  }]
```

### Step 3: Set Pod and Product Relations
```
Use notion-update-page with command: "update_properties"
Set Pod(s) and Products relations using the page URLs
```

### Step 4: Create User Scenarios Inline Database
**CRITICAL**: The Notion API cannot create inline databases directly. You must:

1. Create the database as a child of the brief page:
```
Use notion-create-database with:
  parent: {"type": "page_id", "page_id": "[brief page ID]"}
  title: [{"type": "text", "text": {"content": "User Scenarios"}}]
  properties: {
    "Name": {"type": "title", "title": {}},
    "Scope": {
      "type": "select",
      "select": {
        "options": [
          {"name": "In Scope", "color": "green"},
          {"name": "Out of Scope", "color": "red"}
        ]
      }
    }
  }
```

2. Set database to inline display:
```
Use notion-update-database with:
  database_id: "[database ID]"
  is_inline: true
```

3. Add scenarios to the database:
```
Use notion-create-pages with:
  parent: {"type": "data_source_id", "data_source_id": "[User Scenarios collection URL]"}
  pages: [
    {
      "properties": {"Name": "Scenario title", "Scope": "In Scope"},
      "content": "[Full scenario content]"
    }
  ]
```

### Step 5: Create Deliverables Tracker Inline Database
1. Create the database:
```
Use notion-create-database with:
  parent: {"type": "page_id", "page_id": "[brief page ID]"}
  title: [{"type": "text", "text": {"content": "Deliverables tracker"}}]
  properties: {
    "Deliverable": {"type": "title", "title": {}},
    "Status": {
      "type": "select",
      "select": {
        "options": [
          {"name": "Not started", "color": "default"},
          {"name": "In progress", "color": "blue"},
          {"name": "Not needed", "color": "green"},
          {"name": "Delivered", "color": "green"}
        ]
      }
    },
    "Date": {"type": "date", "date": {}}
  }
```

**NOTE**: The Notion API does not support creating `status` type properties. Use `select` type instead with the same options.

2. Set database to inline display:
```
Use notion-update-database with:
  database_id: "[database ID]"
  is_inline: true
```

3. Add standard deliverables:
```
Use notion-create-pages with:
  parent: {"type": "data_source_id", "data_source_id": "[Deliverables Tracker collection URL]"}
  pages: [
    {"properties": {"Deliverable": "RFC's", "Status": "Not started"}},
    {"properties": {"Deliverable": "Lo-fi Designs", "Status": "Not started"}},
    {"properties": {"Deliverable": "Hi-fi Designs", "Status": "Not started"}},
    {"properties": {"Deliverable": "User Scenarios", "Status": "Delivered"}},
    {"properties": {"Deliverable": "SWAG", "Status": "Not started"}}
  ]
```

### Step 6: Reposition Databases to Correct Sections

**CRITICAL**: When databases are created as children of a page, Notion appends them to the bottom of the page content. You MUST reposition them to their correct sections.

After creating both databases and adding their content, use `notion-update-page` with `command: "replace_content"` to replace the ENTIRE page content with the databases embedded in their correct locations:

1. **User Scenarios database** must appear directly under the `## User Scenarios` header
2. **Deliverables tracker database** must appear under the `## Notes` section, before `## Resource Links`

**Database reference format:**
```
<database url="https://www.notion.so/[db-id]" inline="true" data-source-url="collection://[data-source-id]">Database Name</database>
```

**Example content structure with embedded databases:**
```markdown
## User Scenarios
Each scenario should capture what users are trying to accomplish in their context, not just what they need to do with our product.
<database url="https://www.notion.so/[user-scenarios-db-id]" inline="true" data-source-url="collection://[data-source-id]">User Scenarios</database>
---
## Design Considerations
...
## Notes
- Note 1
- Note 2
<database url="https://www.notion.so/[deliverables-db-id]" inline="true" data-source-url="collection://[data-source-id]">Deliverables tracker</database>
## Resource Links
...
```

**Why this step is required:**
- Notion API appends new child databases to the bottom of page content
- Without this step, both databases will appear at the very end of the page
- Users expect databases in their logical sections, not at the bottom

---

## Standard Deliverables
Always create these rows in the Deliverables Tracker:

| Deliverable | Status |
|-------------|--------|
| RFC's | Not started |
| Lo-fi Designs | Not started |
| Hi-fi Designs | Not started |
| User Scenarios | Delivered (if scenarios are complete) |
| SWAG | Not started |

**Valid Status values**: "Not started", "In progress", "Not needed", "Delivered"

---

## User Scenarios Database Schema
- **Name** (title): Scenario name using verb + noun format
- **Scope** (select): "In Scope" (green) or "Out of Scope" (red)

Each scenario page should contain the full scenario content following the template format.

---

## Required Page Properties
When creating/updating the brief page, set these properties:
- `Project Brief` (title): The brief name
- `Status`: One of "Not Started", "In Discovery", "In Development", "In UAT", "Ready for Launch", "Done"
- `Pod(s)`: Relation to team page
- `Products`: Relation to product page
- `Epic`: URL to Shortcut epic (if available)

---

## Content Structure
The brief page content should follow this structure:

```
## Problem Statement
### What problem are we solving?
[Content]

### Business Impact
[Content]

### Why Now?
[Content]

### Impacted Partners/Clients
[Table]

---

## Solution Overview
[Content]

### Scope Definition
**In Scope:**
[Bullets]

**Out of Scope:**
[Bullets]

### Success Metrics
[Table]

### Dependencies & Prerequisites
[Bullets]

---

## User Scenarios
[User Scenarios inline database goes here]

---

## Design Considerations
[Content]

---

## Technical Implementation
[Content]

---

[Deliverables tracker inline database goes here]

## Resource Links
[Bullets]
```

---

## Troubleshooting

### Database Not Showing as Inline
If the database appears as a child page instead of inline:
1. Use `notion-update-database` with `is_inline: true`
2. Verify by fetching the page and checking `inline="true"` in the database tag

### Status Property Issues
The Notion API does not support creating `status` type properties via API. Use `select` type instead with the same options. The visual difference is minimal.

### Database Reference Not Working
Ensure database references use the correct format without double braces:
```
<database url="https://www.notion.so/[id]" inline="true" data-source-url="collection://[id]">Name</database>
```

### Content Replacement Issues
Use `replace_content_range` with unique selection snippets. If multiple matches exist, use `replace_content` to replace entire content (but be careful to preserve database blocks).

---

## Example Publishing Session

**User**: "Publish the self-service-api-external-partners brief to Notion"

**Claude**:
1. "Before I publish this brief to Notion, I need to confirm:
   - Which pod will own this work?
   - Which product(s) does this feature fall under?"

**User**: "Phoenix pod, Policy API product"

**Claude**:
1. Read brief from `briefs/self-service-api-external-partners.md`
2. Create page in Grapefruit Projects with brief content
3. Set Pod(s) relation to Phoenix
4. Set Products relation to Policy API
5. Create User Scenarios inline database with Scope property, set `is_inline: true`
6. Add scenarios from brief to database
7. Create Deliverables tracker inline database with Status property, set `is_inline: true`
8. Add standard deliverables
9. **Reposition databases**: Use `replace_content` to update the entire page content with databases embedded in their correct sections (User Scenarios under `## User Scenarios`, Deliverables tracker under `## Notes`)
10. Return the Notion page URL to user

---

## Key Reminders

1. **Always ask for Pod and Product first** - Never assume
2. **Use select instead of status** - API limitation
3. **Set is_inline: true** - Databases default to child pages
4. **Add standard deliverables** - 5 standard rows every time
5. **User Scenarios need Scope property** - In Scope/Out of Scope with colors
6. **ALWAYS reposition databases** - Notion appends databases to bottom; you must use `replace_content` to move them to their correct sections (User Scenarios under `## User Scenarios`, Deliverables tracker under `## Notes` before `## Resource Links`)
