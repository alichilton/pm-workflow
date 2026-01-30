# Surecraft Prototypes Skill

## Overview
This skill enables Claude to create interactive HTML/CSS prototypes that match the Surecraft platform's visual design. Prototypes are generated using the **Canary Design System** via MCP, combined with reference screenshots of existing Surecraft UI patterns.

## When to Use This Skill
Use this skill when:
- Creating UI prototypes for features defined in Product Briefs
- Visualizing user scenarios from briefs as clickable mockups
- Demonstrating proposed UX flows to stakeholders
- Iterating on design concepts before Figma hi-fi work
- Validating assumptions about feature placement and interaction patterns

## Prerequisites
Before creating a prototype:
1. **Approved Product Brief**: A brief must exist in the `briefs/` folder
2. **Reference Screenshots**: Screenshots organized by product area in `reference-screenshots/`
3. **User Scenarios**: Clear understanding of the user flows to prototype

## Canary Design System (MCP)

The Canary MCP provides the component library and scaffolds for prototyping. Always use Canary components rather than custom HTML/CSS.

### Reference Documentation

- **Scaffolds Gallery**: https://www.canarydesignsystem.com/scaffolds/
- **Components**: https://www.canarydesignsystem.com/components/
- **Storybook**: https://www.canarydesignsystem.com/

### Key MCP Tools

| Tool | Purpose |
|------|---------|
| `mcp__canary__get_scaffold_overview` | Get overview of all available scaffolds |
| `mcp__canary__get_apptemplate_guide` | **Call first** - understand layout structure for a preset |
| `mcp__canary__search_scaffolds` | Find scaffolds by name or category |
| `mcp__canary__get_scaffold_details` | Get full scaffold info including validation and structure |
| `mcp__canary__get_scaffold_code` | Get ready-to-use scaffold code |
| `mcp__canary__list_scaffolds` | List scaffolds by category/type |
| `mcp__canary__list_components` | Browse all 120+ components |
| `mcp__canary__get_component_details` | Get full props, examples for a component |
| `mcp__canary__search_icons` | Find icons by keyword |
| `mcp__canary__recommend_scaffolds` | Get scaffold recommendations from design description |

### Scaffold Composition Pattern

Scaffolds are **compositional** - combine them to build complete pages:

```
LAYOUT (page shell)     +    PAGE (content)         =    Complete UI
─────────────────────        ─────────────────────        ─────────────────
AppTemplate structure        Forms, tables, cards         Ready prototype
Header, Nav, Footer          User interactions
```

### Scaffold Categories

Canary provides two main scaffold categories. Use `list_scaffolds` with the `category` filter to explore:

#### Admin UI Scaffolds (`admin-ui`)
For internal tools, dashboards, and configuration interfaces.

| Subcategory | Use For | Key Scaffolds |
|-------------|---------|---------------|
| `admin-portal` | Product configuration, settings panels | `layouts/default`, `layouts/workspace` |
| `crm` | Policy details, customer management, data tables | `layouts/default`, `details-pages-with-tabs`, `datatable-pages` |
| `cms` | Content management interfaces | `layouts/default` |

**CRM Scaffold Patterns (commonly used):**
- `admin-ui-crm-layouts-default` - Basic CRM layout structure
- `admin-ui-crm-details-pages-with-tabs` - Policy/customer detail views with:
  - `Header` with `slotTop` for breadcrumbs, `titleSlotRight` for badges
  - `Tabs` with `slot` prop containing `PageTitle` + `Header`
  - `ListCard` / `ListCardItem` for structured data display
  - `SelectButton` for action dropdowns
  - `Timeline` for event history
- `admin-ui-crm-datatable-pages` - Data tables with filters and actions

#### Consumer UI Scaffolds (`consumer-ui`)
For customer-facing flows like quotes, checkout, and self-service portals.

| Subcategory | Use For | Key Scaffolds |
|-------------|---------|---------------|
| `purchase-flow` | Quote forms, checkout, multi-step flows | `layouts/one-column`, `layouts/split` |
| `self-service` | Customer portals, account management | `layouts/default`, `dashboard-pages` |
| `landing-page` | Marketing pages, product landing | `layouts/default` |
| `login-page` | Authentication flows | `layouts/default` |

**Purchase Flow Patterns:**
- `consumer-ui-purchase-flow-layouts-one-column` - Single column quote flow
- `consumer-ui-purchase-flow-layouts-split` - Split layout with form + summary
- Multi-step forms with progress indicators

### AppTemplate Presets

Always use the correct preset for the product area:

| Preset | Use For | Product Areas |
|--------|---------|---------------|
| `admin-portal` | Internal admin tools, configuration panels | Product Config, PSV |
| `crm` | Data tables, detail views, dashboards | CRM, Policy Management |
| `cms` | Content management interfaces | CMS tools |
| `purchase-flow` | Insurance quotes, checkout, multi-step forms | Consumer flows |
| `self-service` | Customer portals, account management | Policyholder portal |
| `landing-page` | Marketing and product landing pages | Public-facing pages |
| `login-page` | Authentication screens | Login/signup flows |

### Prototype Workflow with Canary

```
1. Determine category                → admin-ui or consumer-ui?
2. get_apptemplate_guide(preset)     → Understand structure for preset
3. list_scaffolds(category, type)    → Browse available layouts + pages
4. get_scaffold_details(id)          → Get full code with structure guidance
5. get_component_details(name)       → Look up specific components
6. Combine + customize               → Match reference screenshots
```

### Scaffold Discovery Commands

```typescript
// Get overview of all scaffolds
mcp__canary__get_scaffold_overview()

// List admin UI scaffolds
mcp__canary__list_scaffolds({ category: "admin-ui" })

// List consumer UI scaffolds
mcp__canary__list_scaffolds({ category: "consumer-ui" })

// List only layout scaffolds for CRM
mcp__canary__list_scaffolds({ category: "admin-ui", subcategory: "crm", type: "layout" })

// Search by keyword
mcp__canary__search_scaffolds({ query: "details tabs" })

// Get scaffold with full details
mcp__canary__get_scaffold_details({ id: "admin-ui-crm-details-pages-with-tabs" })
```

## Reference Screenshots

Screenshots are organized by product area in `reference-screenshots/`:

```
reference-screenshots/
├── Product Config/              # Surecraft product configuration
│   ├── Product Config Landing Page.png
│   ├── Product Config - Coverage Landing page.png
│   ├── Product Config - Add Coverage Page.png
│   ├── Product Config - Deductibles Landing Page.png
│   ├── Product Config - Add Deductibles Page.png
│   ├── Product Config - Coinsurance Landing page.png
│   ├── Product Confige - Add Coinsurance Page.png
│   ├── Product Config - Dependencies Landing page.png
│   ├── Product Config - Add dependencies page.png
│   └── Product Config - Edit Assessment.png
│
├── PSV/                         # Policy Settings & Validation
│   ├── PSV Landing Page.png
│   ├── PSV - Minimum Policy duration page.png
│   ├── PSV - Effective date offset.png
│   ├── PSV - Cancellation Window.png
│   ├── PSV - Cancellation notice period.png
│   ├── PSV - MTA timing.png
│   ├── PSV - Reinstatement timing.png
│   ├── PSV - multiple inforce policies.png
│   └── PSV - policy number format.png
│
└── [New Product Area]/          # Add new folders as needed
```

### Using Reference Screenshots

1. **Identify the product area** from the brief (e.g., "Product Config", "PSV")
2. **Load relevant screenshots** using the Read tool to analyze UI patterns
3. **Match patterns to Canary components** - most Surecraft UI maps to Canary
4. **Note customizations** - colors, spacing, specific patterns

### Pattern Mapping: Surecraft → Canary

| Surecraft Pattern | Canary Component/Scaffold |
|-------------------|---------------------------|
| Landing page with table | `admin-ui/crm` layout + `datatable-pages` |
| Policy/Customer detail page | `admin-ui-crm-details-pages-with-tabs` scaffold |
| Add/Edit form page | `admin-ui/admin-portal` + form scaffolds |
| Settings page with sections | `admin-portal` preset + `Section` component |
| Sidebar navigation | `SideNav` + `ActionList` components |
| Data tables | `Table` + `TableContainer` components |
| Form inputs | `TextInput`, `Select`, `NumberInput`, `DateInput` |
| Action dropdowns | `SelectButton` + `ActionList` (not ActionMenu) |
| Action buttons | `Button`, `ButtonGroup`, `SplitButton` |
| Status indicators | `Badge`, `Chip` components |
| Breadcrumb navigation | `Breadcrumbs` + `BreadcrumbsItem` |
| Detail data display | `ListCard` + `ListCardItem` |
| Page headers | `Header` with slot props (`slotTop`, `titleSlotRight`, `action`) |
| Tab pages | `Tabs` with `slot` prop containing `PageTitle` + `Header` |
| Activity timeline | `Timeline` + `Timeline.Item` |
| Confirmation modals | `Modal` with `Button` using `clickDelay` prop |

## Workflow

### Step 1: Gather Context
1. Read the linked Product Brief from `briefs/`
2. Identify the product area (Product Config, PSV, etc.)
3. Load reference screenshots from the matching folder
4. Identify which user scenarios to prototype
5. Ask clarifying questions about scope

### Step 2: Analyze Screenshots + Select Scaffolds
1. Read screenshots from `reference-screenshots/[product-area]/`
2. Call `get_apptemplate_guide` for the appropriate preset
3. Use `recommend_scaffolds` or `search_scaffolds` to find matches
4. Note any Surecraft-specific patterns not in Canary

### Step 3: Build Prototype
1. Get layout scaffold with `get_scaffold_code`
2. Get page scaffold(s) for content
3. Look up component details as needed
4. Combine scaffolds following AppTemplate structure
5. Customize to match screenshot patterns

### Step 4: Save and Present
1. Save prototype to `prototypes/[brief-name]/`
2. Provide instructions for viewing
3. Gather feedback and iterate

## Output Structure

All prototypes live in a **shared React project** at `prototypes/surecraft-prototypes/`. This architecture requires GitHub token setup only once and allows all prototypes to share the same Canary installation.

```
prototypes/surecraft-prototypes/
├── package.json              # Dependencies including @sureapp/canary-design-system
├── .npmrc                    # GitHub packages registry config (gitignored)
├── .npmrc.example            # Template for .npmrc setup
├── .gitignore                # Excludes .npmrc from version control
├── vite.config.ts
├── tsconfig.json
├── index.html
└── src/
    ├── main.tsx              # Entry point with Canary CSS + React Router
    ├── index.css             # Launcher page styles
    ├── App.tsx               # Routes for all prototypes
    ├── Launcher.tsx          # Home screen with prototype cards
    └── prototypes/
        ├── [brief-name]/     # Each prototype gets its own folder
        │   ├── index.tsx     # Main prototype component
        │   └── styles.css    # Prototype-specific styles
        └── [another-brief]/
            ├── index.tsx
            └── styles.css
```

### Adding a New Prototype

1. **Create prototype folder**: `src/prototypes/[brief-name]/`
2. **Create component**: `index.tsx` with the prototype using Canary components
3. **Create styles**: `styles.css` for prototype-specific styling
4. **Add route** in `App.tsx`:
   ```tsx
   import NewPrototype from './prototypes/[brief-name]';
   // In Routes:
   <Route path="/[brief-name]" element={<NewPrototype />} />
   ```
5. **Add launcher card** in `Launcher.tsx`:
   ```tsx
   {
     title: 'Feature Name',
     description: 'Brief description of what this prototype shows',
     path: '/[brief-name]',
     brief: '[brief-name].md',
   }
   ```

### Initial Project Setup (one-time)

The shared project is already created at `prototypes/surecraft-prototypes/`. For first-time use:

1. Navigate to the project:
   ```bash
   cd prototypes/surecraft-prototypes
   ```

2. Create `.npmrc` from template:
   ```bash
   cp .npmrc.example .npmrc
   ```

3. Edit `.npmrc` and add your GitHub token:
   ```
   @sureapp:registry=https://npm.pkg.github.com
   //npm.pkg.github.com/:_authToken=YOUR_ACTUAL_TOKEN_HERE
   ```

4. Install dependencies:
   ```bash
   npm install
   ```

5. Start the dev server:
   ```bash
   npm run dev
   ```

The launcher at `http://localhost:5173/` shows all available prototypes as cards.

### .npmrc Configuration
Canary is on Sure's private GitHub packages registry. The `.npmrc` file is gitignored to protect the token:
```
@sureapp:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=[GITHUB_TOKEN]
```

### Launcher Pattern

The launcher (`src/Launcher.tsx`) displays a card for each prototype with:
- Title and description
- Link to the associated brief
- Navigation to the prototype route

Each prototype includes a "Back to Prototypes" link to return to the launcher.

## Prototype Standards

### Component Usage
- **Always use Canary components** - no custom HTML/CSS
- Use `get_component_details` to understand props and variants
- Use `get_component_props` to check exact prop names/types
- Match component usage to reference screenshots

### Common Prop Gotchas (from experience)
- `Text`: Use `bold` prop, not `weight="semibold"`
- `Button`: Use `emphasis="subtle"` not `variant="ghost"`
- `Button`: Use `clickDelay={2000}` for hold-to-confirm destructive actions
- `Chip`: Use `variant="dismissable"` with `onDelete` callback
- `Header`: Use slot props (`slotTop`, `titleSlotRight`, `action`) for layout
- `Tabs`: Use `slot` prop to embed `PageTitle` + `Header` above tab bar
- `DateInput`: Use `disabled` prop with function `(date: Date) => boolean` for date constraints
- `SelectButton`: Preferred over `ActionMenu` for action dropdowns in CRM
- `Badge`: Use `startIcon` prop for icons, `sentiment` for color variants
- Always check props via MCP before using - API may differ from assumptions

### Icon Usage (Critical)
Canary icons are **SVG strings**, not React components. There are two ways to use them:

**Direct rendering** - use the `Icon` component:
```tsx
import { Icon } from '@sureapp/canary-design-system';
import { ArrowNarrowLeft } from '@sureapp/canary-design-system/icons';

// ✅ Correct - wrap with Icon component
<Icon svgString={ArrowNarrowLeft} />

// ❌ Wrong - will crash with "invalid tag name" error
<ArrowNarrowLeft />
```

**Component props** - icons work directly with `startIcon`, `endIcon`, `icon` props:
```tsx
import { Button, IconButton } from '@sureapp/canary-design-system';
import { Plus, X } from '@sureapp/canary-design-system/icons';

// ✅ Component handles the SVG string internally
<Button startIcon={Plus}>Add Item</Button>
<IconButton icon={X} aria-label="Close" />
```

**Common mistake**: Using icons as JSX elements (`<IconName />`) instead of passing them as values. This causes a cryptic "Failed to execute 'createElement'" error because React tries to create an element with an SVG path as the tag name.

### PSV Prototype Defaults
For PSV (Policy Settings & Validation) prototypes:
- **Locale selection**: Default to `['Nevada']` only - don't include all 50+ states
- **Use `Logic` component**: PSV rules use the If/Then pattern - use `Logic` + `Logic.Row` from the `admin-ui-admin-portal-workspace-pages-default` scaffold
- **Preset**: Always use `admin-portal` preset
- **Sidebar nav items**: Match existing PSV settings (Minimum policy duration, Cancellation window, etc.)

### Running the Prototype
```bash
cd prototypes/surecraft-prototypes
npm run dev
# Opens launcher at http://localhost:5173
# Navigate to specific prototype via launcher cards or direct URL
```

## Clarifying Questions Pattern

Before creating a prototype, ask:
1. "Which user scenarios from the brief should this prototype cover?"
2. "I see reference screenshots for [Product Area] - should I match that style?"
3. "What's the entry point for the user - where do they start?"
4. "Should this be a single page or a multi-page flow?"
5. "Are there any new UI patterns not shown in the reference screenshots?"

## Example Interaction

### Good: Using Canary + Screenshots
**User**: "Create a prototype for the new coverage configuration feature"

**Claude**: "I'll create a prototype for the coverage configuration feature. Let me gather context first.

Looking at the brief and the Product Config reference screenshots, I can see:
- Landing pages use a table layout with action buttons
- Add/Edit pages use form sections with specific input patterns

Let me check the Canary scaffolds that match..."

*[Calls get_apptemplate_guide for admin-portal]*
*[Calls search_scaffolds for admin config patterns]*
*[Reads reference screenshots to match specific patterns]*

"Based on the `admin-portal` preset and the Product Config screenshots, I'll use:
- `admin-ui-admin-portal-layouts-default` for the page structure
- `Table` component matching the Coverage Landing page pattern
- Form layout matching the Add Coverage Page

Which scenarios should I prioritize?"

### Poor: Ignoring Available Tools
**User**: "Create a prototype for the new coverage configuration feature"

**Claude**: "Here's a custom HTML/CSS prototype..."

❌ *This skips Canary components and reference screenshots*

## Quality Checklist

Before delivering a prototype:
- [ ] Used Canary components via MCP (not custom HTML)
- [ ] Referenced appropriate screenshots from `reference-screenshots/`
- [ ] Correct AppTemplate preset for the product area
- [ ] Covers specified user scenarios from the brief
- [ ] Works when opened directly in browser
- [ ] Includes README explaining what's covered

## Adding New Product Areas

When prototyping a new product area:
1. Create folder in `reference-screenshots/[product-area]/`
2. Add representative screenshots of existing UI
3. Document the mapping to Canary components
4. Update this skill file with the new area
