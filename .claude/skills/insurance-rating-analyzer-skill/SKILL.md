---
name: insurance-rating-analyzer
description: Analyzes insurance rating workbooks (Excel or CSV tables) to extract rating steps, identify enrichment lookups, document required inputs, and normalize tables for platform configuration. Produces three separate artifacts: (1) Table Preparation & Normalization Guide, (2) Rating Steps Breakdown, (3) Required Attributes Inventory. Works with any insurance line (commercial, personal, specialty).
---

# Insurance Rating Analyzer Skill

## Purpose

This skill enables Claude to analyze insurance rating workbooks and create comprehensive, platform-ready configuration documentation for any insurance line.

**THREE ARTIFACT OUTPUT:**

When analyzing a rating workbook, Claude produces THREE separate documents:

### Artifact 1: Table Preparation & Normalization Guide
- Complete reference table inventory
- Table structures (columns, keys, returns)
- Normalization requirements for platform compatibility
- State-specific table mapping conditions
- Table relationships and dependencies

### Artifact 2: Rating Steps Breakdown
- Sequential step-by-step rating calculation flow
- Input sources and output destinations for each step
- Formulas and lookup logic
- Conditional execution patterns
- Complete worked example
- Execution order dependencies

### Artifact 3: Required Attributes Inventory
- Complete list of required user inputs
- Data types and valid values
- Conditional field requirements
- Validation rules and dependencies
- Enrichment outputs (system-assigned attributes)
- Input categorization by rating phase

**Works with:** Commercial lines (BOP, WC, GL), Personal lines (HO, Auto), Specialty lines, any insurance product

**Why three artifacts:**
- **Table Guide:** For data engineers configuring table lookups
- **Rating Steps:** For platform developers implementing calculation logic
- **Attributes:** For UI/UX teams building data collection forms
- Separation prevents information overload and enables parallel work streams

---

## When to Use This Skill

Trigger this skill when the user:
- Provides Excel rating workbooks or CSV tables for any insurance product
- Asks to "break down rating steps" or "document rating logic"
- Needs to configure a rater for a rating platform (Sure, Coherent, custom)
- Asks about "table normalization" for rating tables
- Wants to understand "what inputs are needed for rating"
- Mentions "enrichment steps" or "supporting lookups"
- Needs to reverse-engineer rating methodology from Excel

---

## Three-Artifact Output Structure

**When analyzing a rating workbook, Claude produces THREE separate documents:**

### Artifact 1: Table Preparation & Normalization Guide

**Audience:** Data engineers configuring table lookups

**Contents:**
- Complete table inventory (all reference tables)
- Table structure specifications (columns, types, sample data)
- Normalization requirements (multi-column factors → normalized structure)
- State-specific mapping conditions (explicit IF conditions for platform)
- Table dependencies (enrichment sequences, two-stage lookups)

**File name:** `[Product]_Table_Preparation_Guide.md`

---

### Artifact 2: Rating Steps Breakdown

**Audience:** Platform developers implementing calculation logic

**Contents:**
- Rating architecture (single/multi-rater, execution flow)
- Complete step index (all steps numbered and categorized)
- Detailed step specifications (inputs, formulas, outputs, examples)
- Calculation patterns (multiplicative, parallel tracks, conditional)
- Business rules and validations
- Complete worked example (end-to-end calculation)
- Implementation sequence (phased rollout)

**File name:** `[Product]_Rating_Steps_Breakdown.md`

---

### Artifact 3: Required Attributes Inventory

**Audience:** UI/UX teams building data collection forms

**Contents:**
- Attribute categorization (policy, location, coverage-specific)
- Complete attribute specifications (type, values, requirements, conditionals)
- Conditional display logic (which fields show when)
- Validation rules (cross-field dependencies, mutual exclusivities)
- Enrichment outputs (system-assigned, not user inputs)
- UI implementation notes (progressive dropdowns, field groupings)

**File name:** `[Product]_Required_Attributes.md`

---

**Why three artifacts:**
- Prevents information overload (each focuses on specific configuration need)
- Enables parallel work (different teams can work simultaneously)
- Optimizes format for audience (table specs vs implementation vs UI)
- Keeps documents scannable (table guide can be comprehensive without cluttering step flow)

**Production order:** After completing analysis, produce all three artifacts and present together.

---

## Analysis Workflow

### Phase 1: Comprehensive Workbook Inventory

**CRITICAL: Always examine the ENTIRE workbook systematically before analyzing.**

**Step 1: List ALL sheets**
```python
import openpyxl
wb = openpyxl.load_workbook("workbook.xlsx", data_only=False)
for sheet_name in wb.sheetnames:
    print(f"{sheet_name}: {sheet.max_row} rows x {sheet.max_column} cols")
```

**Step 2: Categorize sheets by type**

Identify:
- **Calculation sheets**: Contain formulas, inputs, outputs (often: rater_*, calc_*, rating_*, Premium*, input/output)
- **Reference tables**: Contain lookup data (often: prop_*, liab_*, numbered like "301.A", descriptive names)
- **Supporting sheets**: Metadata, logs, instructions (often: log_*, Index, Preface, ChangeLog)

**Step 3: Count reference tables by category**
- Property tables (start with `prop_*` or similar)
- Liability tables (start with `liab_*` or similar)
- Supporting/enrichment tables (territory, classification, etc.)
- Get total count - this tells you complexity level

**If Excel workbook provided:**

1. **Inventory Phase:**
   - List ALL sheets with dimensions
   - Categorize: calculation sheets vs reference tables vs supporting
   - Count tables by type (property: X, liability: Y, supporting: Z)
   - Identify sub-calculation sheets (sheets referenced by formulas in main calc sheets)

2. **Calculation Sheet Analysis:**
   - For EACH calculation sheet:
     - Examine structure (input rows, calculation rows, output rows)
     - Extract ALL formulas (don't skip any rows)
     - Identify formula patterns (lookups, calculations, conditionals)
     - Note cell references to other sheets (sub-calculations)

3. **Formula Extraction:**
   - **Load with formulas preserved:** `openpyxl.load_workbook(file, data_only=False)`
   - **Extract each cell's formula:** Check if `str(cell.value).startswith('=')`
   - **Trace dependencies:** Note which cells reference other cells/sheets
   - **Identify lookup patterns:** VLOOKUP, INDEX-MATCH, XLOOKUP, table references
   - **Identify calculation patterns:** Arithmetic operations, PRODUCT, SUM, ROUND
   - **Identify conditional patterns:** IF statements, nested conditions

4. **Reference Table Structure:**
   - For each table: examine columns (lookup keys vs factor/rate columns)
   - Identify multi-column factor patterns (need normalization)
   - Note range-based lookups (columns like "3-10", "100-299")
   - Document table purposes from column names and data patterns

5. **Data Flow Tracing:**
   - Start from final output (premium calculation)
   - Work backward through formulas to trace all inputs
   - Map which outputs feed into which inputs
   - Create dependency graph

**If CSV tables provided:**
1. Examine each table structure (column names, data patterns)
2. Identify lookup keys (match criteria columns) vs factor/rate columns
3. Infer table purposes from names and structures
4. **Ask user for calculation sequence** - CSVs don't contain formulas
5. Ask: "What is the formula or step sequence that uses these tables?"

**If single sheet with multiple tables:**
1. Identify table boundaries (separated by blank rows, different headers)
2. Treat each table section as a separate lookup table
3. Document row ranges for each table (e.g., Table 1: rows 5-46, Table 2: rows 51-87)
4. Analyze each table independently for lookup keys and returns
5. **Ask user how tables are combined:** "Are results from both tables added, multiplied, or used separately?"

**If neither provided:**
1. Ask user to upload workbook or CSVs
2. Cannot proceed without rating table structures

---

### Phase 1.5: Complete Coverage Inventory - Critical Step

**PRINCIPLE:** Rating workbooks contain ALL coverages users can select, including optional. You must document ALL of them for complete configuration.

**Why this matters:**
- Optional coverages are still part of the rater - users can elect them
- Each has its own rating logic that must be configured
- Missing optional coverages = incomplete platform configuration
- "Optional" means user chooses yes/no, not "optional to document"

**Systematic Coverage Discovery:**

**For each calculation sheet:**

1. **Scan EVERY row** from top to bottom
   - Don't stop after finding core rating logic
   - Coverage sections may be separated by blank rows
   - Sub-calculations may reference other sheets

2. **Identify coverage section boundaries:**
   - Headers: Usually column A, no colon, descriptive (e.g., "Swimming Pools", "Equipment Breakdown")
   - Inputs: Rows with labels ending in ":" (e.g., "Elected:", "Limit:", "Number of Pools:")
   - Blank rows often separate coverage sections

3. **For each coverage section found:**
   - Extract coverage name
   - List all input fields (rows with ":" labels)
   - Extract all formulas in that section
   - Note if formulas reference sub-calculation sheets
   - Determine if mandatory or optional (check for "Elected:" field)

4. **Track sub-calculation sheets:**
   - If formula = `=other_sheet!CellRef`, note the dependency
   - Example: `=SUM(prop_oth_eqb!L8,prop_oth_eqb!L16)` means must examine prop_oth_eqb
   - Queue sub-sheets for analysis
   - Document sub-sheet calculations as child steps

5. **Count and categorize:**
   - Property additional coverages: Count all found
   - Liability endorsements: Count all found
   - Class-specific: Count all found
   - Report totals to verify completeness

**Example Discovery Pattern:**

```
Sheet: rater_prop_other (76 rows)

Scan finds:
Row 1: "Swimming Pools" (header)
Row 2-4: Inputs and formulas for pools
Row 5: Blank
Row 9: "Mine Subsidence" (header)
Row 10-11: Inputs for mine subsidence
Row 12: Blank
Row 13: "Cyber Incident Exclusion (BP 15 60)" (header)
... continue through row 76

Result: 9 distinct property additional coverages identified
```

**Never assume - always discover through systematic crawling.**

**Formula Extraction is Critical:**

Simply noting "uses table X" is insufficient. Extract the actual formula because:
- Shows exact match criteria (concatenated keys, complex conditionals)
- Reveals calculation structure (order of operations, factor interactions)
- Identifies dependencies (which cells feed into which)
- Explains conditional logic (when steps execute vs skip)

---

### Phase 2: Identify Rating Architecture

**Detect patterns in the workbook:**

**Single-Rater vs Multi-Rater:**
- Check for separate calculation sheets (e.g., "Location Rater" + "Policy Rater")
- Check for intermediate outputs that become inputs to another calculation
- If multi-rater: Document the rater hierarchy and data flow between raters

**Coverage Structure:**
- Identify what coverages are being rated (Property, Liability, Cov A/B/C, etc.)
- Check if coverages are rated separately or together
- Detect parallel calculation tracks (e.g., Building vs BPP, or multiple perils)

**Rating Methodology:**
- Multiplicative factor model: Base × Factor1 × Factor2 × ... × LCM
- Peril-based: Separate calculations per peril type
- Additive: Summing components
- Hybrid: Combination approaches

**Don't assume** specific structures - detect what's actually present.

### Phase 3: Extract Rating Steps with Formula Analysis

**CRITICAL: Extract formulas, not just table references. Formulas show HOW fields relate.**

For each step in the rating calculation, extract from the workbook:

**From Calculation Sheets:**

1. **Identify the row** containing the step
2. **Extract the label** (usually column A)
3. **Extract input values** (usually column B or C)
4. **Extract the FORMULA** (usually columns E, F, or beyond)
   - Get the actual formula string (with data_only=False)
   - Don't just get the calculated value
   - Formula shows: table references, cell dependencies, calculation logic

5. **Parse the formula** to understand:
   - Is it a lookup? (INDEX, MATCH, VLOOKUP, XLOOKUP)
   - Is it a calculation? (arithmetic, PRODUCT, SUM)
   - Is it conditional? (IF statement)
   - What cells does it reference? (dependencies)
   - What tables does it reference? (tbl_* names)

**Formula Analysis Examples:**

**Lookup Formula:**
```
=INDEX(tbl_prop_lc[bldg],MATCH(input_loc_st_territory,tbl_prop_lc[lookup],0))

Parse this as:
- Type: Lookup
- Table: prop_lc
- Return Column: bldg
- Match Criteria: input_loc_st_territory (which is st + "_" + territory)
- Lookup Column: lookup (concatenated key column)
```

**Conditional Lookup:**
```
=IF(input_prop_whexcl="Yes",INDEX(tbl_prop_whexcl[bldg],MATCH(key,lookup,0)),0)

Parse this as:
- Type: Conditional Lookup
- Condition: input_prop_whexcl = "Yes"
- If True: Look up in prop_whexcl table
- If False: Return 0
- Table: prop_whexcl
- Return: bldg column
```

**Calculation Formula:**
```
=ROUND(PRODUCT(E7:E15),3)

Parse this as:
- Type: Calculation
- Operation: Multiply cells E7 through E15
- Inputs: Cells E7, E8, E9, E10, E11, E12, E13, E14, E15
- Each cell E7-E15 contains a factor from a previous step
```

**Multi-Stage Calculation:**
```
=ROUND((E2-(E3*E5)-E6)*E4,3)

Parse this as:
- Type: Calculation
- Formula: (E2 - (E3 × E5) - E6) × E4
- Inputs: E2 (base value), E3 (credit 1), E5 (factor), E6 (credit 2), E4 (multiplier)
- Shows how multiple adjustments combine
```

**Sub-Calculation Reference:**
```
=SUM(prop_oth_eqb!L8,prop_oth_eqb!L16)

Parse this as:
- Type: Reference to sub-calculation sheet
- Sub-Sheet: prop_oth_eqb
- Cells: L8 and L16 (two separate calculations being summed)
- Action Required: Examine prop_oth_eqb sheet to understand those calculations
```

**For each step, document:**

**Step Specification:**
- **Step number** (sequential, enrichment numbered first)
- **Step name** (descriptive, from label in column A)
- **Sheet location** (sheet name, row number, column letters)
- **Step type**:
  - `enrichment` - Derives rating inputs from user inputs
  - `lookup` - Table lookup returning factors/rates
  - `calculation` - Arithmetic on previously calculated values
  - `conditional-lookup` - Lookup only if condition met
  - `conditional-calculation` - Calculation only if condition met
  - `sub-calculation` - References another calculation sheet
- **Coverage/Track** (if applicable): Which coverage or parallel track (Building vs BPP)
- **Exact formula** (from workbook cell)
- **Parsed formula** (interpreted with inputs identified)
- **Table name** (if lookup step)
- **Match criteria** (exact lookup keys from formula)
- **Return columns** (what the lookup returns)
- **Conditional logic** (if conditional)
- **Inputs required** (with cell references and sources)
- **Outputs produced** (with cell locations where used)
- **Dependencies** (which prior steps this depends on)

**Critical Pattern Recognition:**

```
LOOKUP STEP PATTERNS:
=INDEX(table[column],MATCH(key,table[key_col],0))
=VLOOKUP(key, table, col_num, FALSE)
=XLOOKUP(key, search_range, return_range)
→ Extract: table name, match key formula, return column

CALCULATION PATTERNS:
=ROUND(PRODUCT(E7:E15),3)
=E2 * E3 * E4
=SUM(range)
=(E2-(E3*E5)-E6)*E4
→ Extract: which cells multiply/add/subtract, formula structure

CONDITIONAL PATTERNS:
=IF(condition, value_if_true, value_if_false)
=IF(input="Yes",INDEX(...),0)
=IF(OR(cond1,cond2),formula,default)
→ Extract: condition, true branch, false branch

SUB-CALCULATION PATTERNS:
=other_sheet!CellRef
=SUM(other_sheet!L8,other_sheet!L16)
→ Extract: referenced sheet name, cell references
→ Action: Must examine that sheet to understand calculation
```

**Handling Parallel Tracks:**

When formulas exist in multiple columns (e.g., Column E for Building, Column F for BPP):
- Document both formulas
- Note if they're identical or different
- Identify which track each applies to
- Track where they converge (usually at final premium sum)

**Example:**
```
Row 8:
  Col E (Building): =INDEX(tbl_prop_rate_no[bldg],MATCH(key,lookup,0))
  Col F (BPP):      =INDEX(tbl_prop_rate_no[bpp],MATCH(key,lookup,0))

Document as:
- Type: Lookup (parallel for Building and BPP)
- Table: prop_rate_no
- Match: Same key for both
- Returns: Different columns (bldg vs bpp)
- Pattern: Parallel calculation track
```

**Handling Sub-Calculation Sheets:**

When a formula references another sheet:
1. Note the reference in the main step
2. Examine the referenced sheet
3. Document that sheet's calculations as sub-steps
4. Show the dependency chain

**Example:**
```
Main sheet formula: =SUM(prop_oth_eqb!L8,prop_oth_eqb!L16)

Document as:
- Main Step: Equipment Breakdown Total
- References: prop_oth_eqb sheet cells L8 and L16
- Sub-steps: Must document what prop_oth_eqb calculates in cells L8 and L16
```

### Phase 2: Identify Rating Architecture

**Step Specification:**
- **Step number** (sequential, enrichment numbered first)
- **Step name** (descriptive, include coverage context if multi-coverage)
- **Step type**:
  - `enrichment` - Derives rating inputs from user inputs
  - `lookup` - Table lookup returning factors/rates
  - `calculation` - Arithmetic on previously calculated values
  - `conditional-lookup` - Lookup only if condition met
  - `conditional-calculation` - Calculation only if condition met
- **Coverage/Track** (if applicable): Which coverage or parallel track
- **Table name** (if lookup step)
- **Lookup keys** (match criteria for table)
- **Return columns** (what the table returns)
- **Formula** (if calculation step)
- **Condition** (if conditional step)
- **Inputs required** (with sources noted)
- **Outputs produced** (with usage destinations)

**Formula Pattern Recognition:**

```
LOOKUP PATTERNS:
=VLOOKUP(key, table, col, FALSE)
=XLOOKUP(key, search_array, return_array)
=INDEX(return_range, MATCH(key, search_range, 0))
→ Type: lookup

CALCULATION PATTERNS:
=A5 * B5 * C5
=SUM(range)
=A5 / 100
→ Type: calculation

CONDITIONAL PATTERNS:
=IF(condition, VLOOKUP(...), default)
=IF(flag="Yes", formula, 1.0)
→ Type: conditional-lookup or conditional-calculation

MULTI-STAGE PATTERNS:
=VLOOKUP(VLOOKUP(A2, table1, 2, 0), table2, 3, 0)
→ Indicates enrichment + rating lookup
```

**Execution Order:**
- Follow formula dependencies (cells that reference other cells)
- Enrichment lookups come first (derive inputs for rating)
- Rating lookups accumulate factors
- Final calculations apply rates to exposures


### Phase 3.5: Complete Coverage Extraction - Critical Methodology

**CRITICAL PRINCIPLE:** Rating workbooks include ALL coverages that users can select. You must document EVERY coverage, not just "core" rating steps.

**Why:**
- Optional coverages are still part of the rater configuration
- Each optional coverage has rating logic that must be implemented
- Users can elect any optional coverage during purchase flow
- Missing documentation = incomplete platform configuration

**Systematic Coverage Discovery:**

**For each calculation sheet in the workbook:**

1. **Scan EVERY row** from first to last
   - Don't stop after finding core rating
   - Additional coverages often come after core rating
   - Some sheets have 200+ rows of optional coverages

2. **Identify coverage section boundaries:**
   - **Headers:** Column A, no trailing colon, descriptive labels
     - Examples: "Swimming Pools", "Equipment Breakdown Protection", "Pharmacists Endorsement (BP 08 07)"
   - **Input rows:** Labels ending with ":" (e.g., "Elected:", "Limit:", "Number of Units:")
   - **Blank rows:** Often separate coverage sections
   - **Formula rows:** Contain calculation logic

3. **For each coverage section:**
   - Extract coverage name (from header row)
   - List ALL input fields (every row with ":" label)
   - Extract ALL formulas (column E, F, or other calculation columns)
   - Note conditional logic (check "Elected:" field for optional vs mandatory)
   - Identify table references in formulas
   - Check for sub-calculation sheet references (e.g., `=other_sheet!CellRef`)

4. **Check for sub-calculation sheets:**
   - **Pattern:** `=SUM(sub_sheet!L8,sub_sheet!L16)` or `=sub_sheet!$G$9`
   - **Action:** Add sub_sheet to analysis queue
   - **Document:** Both the main formula AND the sub-sheet's calculations
   - **Complex coverages** often have dedicated calculation sheets

5. **Count and verify:**
   - Property additional: Typically 8-15 coverages
   - Liability endorsements: Typically 25-50 endorsements
   - Class-specific: Typically 3-10 coverages
   - Report: "Found X property additional, Y liability endorsements, Z class-specific"
   - This helps verify nothing was missed

**Example Pattern from BOP:**

Sheet `rater_liab_other` has 252 rows with 38 separate endorsements:
- Rows 1-3: Cyber Incident Exclusion
- Rows 7-9: Data Privacy Exclusion
- Rows 13-15: Abuse/Molestation Exclusion
- ... continues through row 252
- Some have 2-3 rows, others have 8-10 rows (professional liability more complex)

**Systematic extraction found all 38 by scanning every row, not by assuming structure.**

**Sub-Calculation Sheet Handling:**

When main sheet formula references another sheet:

```
Main: =SUM(prop_oth_eqb!L8,prop_oth_eqb!L16)
→
Queue for analysis: prop_oth_eqb sheet
→
Examine prop_oth_eqb:
  - Cell L8 formula: [extract and document]
  - Cell L16 formula: [extract and document]
  - Any tables those formulas reference: [document]
→
Document as:
  Main Step: Equipment Breakdown (references sub-sheet)
  Sub-Step 1: Building EQB calculation (prop_oth_eqb!L8)
  Sub-Step 2: BPP EQB calculation (prop_oth_eqb!L16)
```

**Workbook Crawling Checklist:**

Before moving to formula extraction, verify:
- [ ] Listed all sheets with dimensions
- [ ] Categorized calculation vs reference sheets
- [ ] Counted reference tables (property: X, liability: Y, supporting: Z)
- [ ] Identified all calculation sheets (typically 4-8 sheets)
- [ ] Scanned each calculation sheet for coverage section count
- [ ] Identified any sub-calculation sheets referenced
- [ ] Have total coverage count (core + additional/optional)

**Common Mistake:** Documenting only the "core" rating steps and skipping the 40-60 optional coverages that follow in the same workbook. Don't make this mistake.

---

### Phase 4: Identify Enrichment Steps

**Enrichment Definition:**
Supporting lookups that **derive rating inputs from user inputs** before core rating begins.

**Common Patterns:**

**Geographic Enrichment:**
- ZIP code → Territory/Region
- Address → Protection class
- Address → Catastrophe zone
- County → Rate group

**Classification Enrichment:**
- Class code → Rating attributes (rate groups, categories, indicators)
- Occupancy type → Risk category
- Business type → Classification group

**Property Enrichment:**
- Year built → Age category
- Square footage → Size band
- Construction materials → Construction class

**Detection Method:**
1. Identify inputs to rating steps that aren't direct user inputs
2. Trace backward through formulas to find their source
3. If source is a lookup table deriving from user input → enrichment step
4. If no lookup found, it's likely a direct user input

**Documentation:**
- Number enrichment steps before rating steps (E1, E2, or Steps 1-N)
- Note which rating steps use each enrichment output
- Include `outputUsedIn: ['step-5', 'step-8']` arrays

### Phase 5: Create Input Inventory

**Categorize all inputs:**

1. **User-Provided Inputs** - Collected from insured/applicant
2. **Enrichment Outputs** - Derived via supporting lookups
3. **Calculated Values** - Intermediate or final calculations

**Only document #1 and #2** in purchase flow input specifications. Don't include intermediate calculated values (like accumulated factors, rates).

**For each user input or enrichment output:**

| Attribute | Data Type | Valid Values/Range | Required | Sample Value | Notes |
|-----------|-----------|-------------------|----------|--------------|-------|
| attribute_name | String/Integer/Decimal/Boolean/Date | Specific values or range | Yes/No/Conditional | example | Context |

**Data Types:**
- String: Text values, codes, categories
- Integer: Whole numbers (counts, years, dollar amounts without decimals)
- Decimal: Numbers with decimals (percentages, factors, dollar amounts)
- Boolean: Yes/No, True/False
- Date: Calendar dates

**Grouping:**
- Policy-level (collected once per policy)
- Location/Risk-level (per location/building/vehicle)
- Coverage-specific (only for certain coverages)
- Optional (for additional coverages/endorsements)

### Phase 6: Normalize Tables for Platform Constraints

**Platform Constraint (Common to Sure, Coherent, and others):**
Many platforms cannot dynamically select which factor column to return based on an input value.

**The Problem:**
```
Table has multiple factor columns:
  factor_A | factor_B | factor_C

Rating logic:
  IF condition = 'A' THEN use factor_A
  ELSE IF condition = 'B' THEN use factor_B
  ELSE use factor_C

Platform limitation:
  Cannot configure "return factor_A OR factor_B OR factor_C based on input"
```

**The Solution: Normalization**
Make the selector part of the lookup key, collapse factor columns into one.

**Detection Pattern:**

Look for tables where:
1. Multiple columns contain similar types of values (all factors, all rates, all premiums)
2. Column names follow a pattern (grp_a/grp_b/grp_c, P1/P2/P3, factor_type1/factor_type2)
3. Rating step selects which column based on a variable
4. Only ONE of these columns is used per rating calculation

**Tables that DON'T need normalization:**
- Tables where ALL factor columns are returned and used (e.g., building_factor AND bpp_factor both used)
- Tables with single factor column
- Tables where columns represent different attributes, not alternative values

**For each table needing normalization:**

Document:
1. **Table name**
2. **Current structure** (problematic column pattern)
3. **Issue**: "Dynamic column selection needed based on [variable]"
4. **Normalized structure** (with selector as lookup key)
5. **Transformation details**: Row count impact, new columns
6. **Configuration notes**: How to implement in platform

**Generic Normalization Pattern:**

```
BEFORE:
lookup_key_1 | lookup_key_2 | option_A | option_B | option_C
-------------|--------------|----------|----------|----------
value1       | value2       | 1.5      | 2.0      | 2.5

AFTER:
lookup_key_1 | lookup_key_2 | selector | factor
-------------|--------------|----------|-------
value1       | value2       | A        | 1.5
value1       | value2       | B        | 2.0
value1       | value2       | C        | 2.5

Result: Rows multiply by number of options (3x in this case)
```

### Phase 7: Create Visual Flows

**Generate flow diagrams showing:**

1. **Overall architecture** (single rater, multi-rater, or complex hierarchy)
2. **Calculation flow per coverage/track** (if parallel tracks exist)
3. **Data dependency flow** (enrichment → rating → premium)

**Universal Flow Pattern:**

```
[Input/Enrichment Phase]
  User Input A → Enrichment Lookup X → Derived Value M
  User Input B → Enrichment Lookup Y → Derived Value N
        ↓
        ▼
[Rating Phase - Track 1]
  Step 1: Lookup (using M, N)
     Table: table_name
     Returns: value1
        ↓
        ▼
  Step 2: Lookup or Calculation
     × factor or + value
        ↓
        ▼
  Step N: Calculate Premium
     = result

[Rating Phase - Track 2] (if applicable)
  (Similar flow for parallel coverage)

[Combination Phase] (if applicable)
  Track 1 + Track 2 = Total
```

**Adapt the flow structure to match the actual rating methodology detected.**

### Phase 8: Document Step-by-Step

**Generic Step Template:**

```markdown
#### Step [N]: [Descriptive Name]
**Purpose:** [What this step accomplishes in rating logic]

**Type:** [enrichment | lookup | calculation | conditional-lookup | conditional-calculation]

**Applies To:** [Which coverage(s), track(s), or peril(s)]

**Inputs Required:**
- input_1: [value] (source: user input | enrichment step X | step Y output)
- input_2: [value]

**Table Configuration:** (if lookup)
- **Table Name:** [table_name or sheet_name]
- **Lookup Keys:** [key1, key2, key3]
- **Match Logic:** [exact match | range match | fallback pattern]
- **Return Columns:** [column1, column2]
- **Fallback:** [If applicable, e.g., state-specific → "Multi" default]

**Formula:** (if calculation)
```
[formula expression]
```

**Condition:** (if conditional)
```
IF [condition] THEN [action] ELSE [default]
```

**Outputs:**
- output_1 → Used in: [Step X, Step Y]
- output_2 → Used in: [Step Z]

**Example:**
```
Input: [key1] = [value1], [key2] = [value2]
Lookup: [table] WHERE [key1] = [value1] AND [key2] = [value2]
Returns: [factor1] = [result1], [factor2] = [result2]
```

**Platform Configuration Notes:**
- [Any special considerations for implementation]
```

**Adapt terminology** to match the actual insurance product (don't force BOP terminology onto homeowners rater).

---

## Universal Rating Patterns

### Pattern 1: Multiplicative Factor Model

```
Base Rate/Loss Cost (lookup)
  × Relativity Factor 1 (lookup)
  × Relativity Factor 2 (lookup)
  × Relativity Factor N (lookup)
  × Loss Cost Multiplier / Expense Factor (lookup)
  = Final Rate
  × Exposure / Limit (calculation)
  = Premium
```

**Indicators:**
- Many lookup steps returning factors
- Factors multiply together
- Final step multiplies by exposure/limit

**Examples:** BOP, Workers Comp, Commercial Auto

### Pattern 2: Flat Rate Tables (Direct Premium Lookup)

```
Step 1: Base Coverage Premium Lookup
   Table: Base rate table
   Keys: Attribute ranges/bands (units, limits, etc.) + selector
   Returns: Final premium (no further calculation)

Step 2: Optional Coverage Premium Lookups (if elected)
   Table: Endorsement rate table(s)
   Keys: Coverage type + limit
   Returns: Final premium per coverage

Step 3: Sum Premiums
   Total = Base Premium + Sum(Elected Endorsements)
```

**Indicators:**
- Rate tables return final dollar amounts, not factors
- No multiplicative factor accumulation
- Simple addition of base + optional coverages
- Minimal calculation steps (just summation)
- Rate tables organized by exposure bands (unit ranges, limit tiers)

**Examples:** Simple tenant insurance, renters programs, basic liability products

**Key Characteristic:** The "rating" is mostly just table lookup - complexity is in the rate table itself, not the calculation logic.

### Pattern 3: Peril-Based Rating

```
For each Peril (Fire, Theft, Water, etc.):
  Base Rate for Peril (lookup)
    × Factor 1 for Peril (lookup)
    × Factor 2 for Peril (lookup)
    = Rate for Peril
    × Coverage Limit (calculation)
    = Premium for Peril

Total Premium = Sum of all Peril Premiums
```

**Indicators:**
- Tables have columns for different perils (P1, P2, P3 or Fire, Theft, Water)
- Separate calculations per peril
- Final sum of peril premiums

**Examples:** Homeowners (HO-3), Dwelling Fire

### Pattern 4: Parallel Track Rating

```
Track A (e.g., Building):       Track B (e.g., Contents):
  Base Rate A                     Base Rate B
  × Factors A                     × Factors B
  = Premium A                     = Premium B
        ───────────────┬──────────────
                      ▼
                 Combined Premium
```

**Indicators:**
- Tables have paired columns (building/contents, cov_a/cov_b, etc.)
- Separate calculation columns in workbook
- Both tracks go through similar steps
- Combine at end

**Examples:** BOP (Building/BPP), Package policies

### Pattern 5: Additive Components

```
Base Premium (lookup or calculation)
  + Additional Coverage 1 (lookup)
  + Additional Coverage 2 (lookup)
  + Additional Coverage N (lookup)
  = Total Premium
```

**Indicators:**
- Steps add rather than multiply
- Optional coverages have separate premiums
- Final step sums components

**Examples:** Programs with many optional endorsements

**Don't assume which pattern** - detect from formulas, table structures, and calculation logic.

---

### Range-Based Lookup Keys

**Pattern:** When a lookup key is a range (e.g., "3-10 units", "100-299", "$50K-$100K"):

**In Source Table:**
```
number_of_units | limit  | premium
3-10            | 5000   | 8.75
11-49           | 5000   | 6.75
50-99           | 5000   | 5.00
```

**For Platform Configuration - Normalize to Min/Max:**
```
units_min | units_max | limit  | premium
3         | 10        | 5000   | 8.75
11        | 49        | 5000   | 6.75
50        | 99        | 5000   | 5.00
```

**Lookup Logic:**
```
WHERE [input_value] >= units_min
  AND [input_value] <= units_max
  AND limit = [limit_input]
```

**Transformation:**
- Split range column into two: `[column]_min` and `[column]_max`
- Parse range string (e.g., "3-10" → min: 3, max: 10)
- Handle special cases: "300+" → min: 300, max: 999999 (or appropriate ceiling)
- Same number of rows, just different column structure

**Common range patterns:**
- Numeric ranges: "1-5", "6-10", "11-50"
- Open-ended ranges: "100+", "500+"
- Limit bands: "$0-$50K", "$50K-$100K"
- Text ranges: May need mapping table (e.g., "Small/Medium/Large" → numeric bounds)

---

## Table Analysis Patterns

### Universal Table Types

**Base Rate/Loss Cost Tables:**
- **Purpose:** Starting point for rating
- **Pattern:** Geographic or risk attribute keys → base values
- **Returns:** Loss costs (for factor models) OR final premiums (for flat rate models)
- **Example:** state + territory → base_loss_cost
- **Example:** unit_range + limit → monthly_premium

**Relativity/Factor Tables:**
- **Purpose:** Adjust base rates for risk characteristics
- **Pattern:** Risk attribute → multiplicative factor
- **Example:** construction_type → construction_factor
- **Range:** Typically 0.5 - 3.0 (but can vary widely)
- **Note:** Not present in flat rate table models

**Premium Tables (Flat Rate):**
- **Purpose:** Direct premium lookup with no further calculation
- **Pattern:** Exposure/limit bands → final premium
- **Example:** number_of_units_range + coverage_limit → monthly_premium
- **Note:** Returns dollar amounts, not factors

**Endorsement/Optional Coverage Tables:**
- **Purpose:** Flat charges for optional coverages
- **Pattern:** Coverage selection + attributes → premium
- **Example:** coverage_type + limit → endorsement_premium
- **Additive:** Sum all elected endorsement premiums

**Expense/Loading Tables:**
- **Purpose:** Add company expenses, profit, contingencies
- **Pattern:** State or other grouping → multiplier
- **Common names:** LCM, expense_factor, premium_tax, policy_fee
- **Note:** Not present in flat rate models (already loaded into rates)

**Mapping Tables (Enrichment):**
- **Purpose:** Derive rating inputs from user inputs
- **Pattern:** User attribute → rating attribute
- **Examples:** ZIP → territory, class_code → rate_group

### Range Matching in Lookup Tables

**Pattern:** Table contains range columns instead of discrete values

**Typical Structure:**
```
attribute_min | attribute_max | other_keys | premium/factor
--------------|---------------|------------|----------------
3             | 10            | key2       | value1
11            | 49            | key2       | value2
50            | 99            | key2       | value3
```

**Alternative Notation:**
- "3-10" (text range in single column)
- "100 - 299" (text with spaces)
- "300 +" (open-ended upper bound)

**Platform Normalization:**
Split text ranges into separate min/max columns:

```
BEFORE (text range):
units_range | limit | premium
------------|-------|--------
3-10        | 5000  | 8.75
11-49       | 5000  | 6.75

AFTER (numeric bounds):
units_min | units_max | limit | premium
----------|-----------|-------|--------
3         | 10        | 5000  | 8.75
11        | 49        | 5000  | 6.75
```

**Lookup Logic:**
```
WHERE user_value >= units_min
  AND user_value <= units_max
  AND limit = selected_limit
```

**Special Cases:**
- "300 +" → units_min = 300, units_max = 999999 (or NULL for unbounded)
- Open ranges need clear documentation

### Identifying Lookup Keys vs Factor Columns

**Lookup Keys (Match Criteria):**
- Discrete values that identify which row to use
- Often categorical (state, territory, construction_type)
- Or ranges (limit_min, limit_max for range matching)
- Usually on left side of table

**Factor/Rate Columns (Returned Values):**
- Numeric values returned from lookup
- Factors (multiply into calculation): typically 0.1 - 5.0
- Rates (per unit of exposure): vary widely
- Premiums (flat charges): dollar amounts
- Usually on right side of table

**Multi-Column Factor Pattern (Normalization Trigger):**
- Multiple columns with similar value ranges
- Column names suggest alternatives (grp_a/grp_b, option1/option2, P1/P2/P3, professional/owner_operator)
- Only ONE column used per rating execution
- Selection depends on another input variable

**Important:** Even if columns have the SAME values (e.g., professional=1.5, owner_operator=1.5), if they represent a choice, normalization may still be needed for clean data modeling.

### Multiple Tables in Single Sheet

**Pattern:** Some workbooks have multiple distinct lookup tables in the same sheet, separated by blank rows or section headers.

**Detection:**
- Different header rows at different positions
- Blank rows separating table sections
- Section labels (e.g., "Base Coverage" vs "Coverage Endorsements")
- Different column structures between sections

**Handling:**
- Treat as separate logical tables even though same physical sheet
- Document each table separately
- Number them (Table 1, Table 2) or name by section
- Note row ranges: "Table 1 (Rows 5-46)", "Table 2 (Rows 51-87)"

**Configuration Implications:**
- May need to extract into separate physical tables for platform
- Each table has its own lookup logic
- Results from tables may be combined (added, multiplied, etc.)

**Example:**
```
Sheet: Rate Table (TLL)

Table 1: Base Coverage (Rows 5-46)
  Lookup Keys: units_range + limit + program_type
  Returns: monthly_premium

Table 2: Endorsements (Rows 51-87)
  Lookup Keys: coverage_type + limit + program_type
  Returns: monthly_premium

Premium Calculation:
  Base (from Table 1) + Sum(Elected endorsements from Table 2)
```

---

## Key Differences to Address

### Don't Hardcode Coverage Names

**BOP-specific (too narrow):**
- "Building and BPP separation"
- "Property and Liability"

**Generic (better):**
- "Coverage A and Coverage B calculations"
- "Primary coverage and additional coverages"
- "Parallel calculation tracks" (detect track names from workbook)

### Don't Hardcode Rating Concepts

**BOP-specific (too narrow):**
- "Occupant vs Lessor risk types"
- "PAY/SALES/LOI exposure bases"
- "Rate Number and Class Group"

**Generic (better):**
- "Risk classification system" (describe what's actually present)
- "Exposure measurement basis" (describe actual bases used)
- "Risk relativity groups" (describe actual grouping)

### Don't Assume Rating Methodology

**Too specific:**
- "Multiplicative factor model" (only mention if detected)

**Generic:**
- Detect and describe the actual methodology:
  - "This rater uses a multiplicative factor approach..."
  - "This rater calculates separate premiums per peril..."
  - "This rater combines additive and multiplicative elements..."

### Don't Prescribe Table Names

**Too specific:**
- "prop_lc table contains..."
- "liab_class_grp table..."

**Generic:**
- "The base loss cost table (named '[actual_name]') contains..."
- "Table [sheet_name] provides [purpose]..."
- Use actual table/sheet names from workbook

---

## Normalization: Generic Approach

### Detection Algorithm

For each table:

1. **Count factor/rate columns** (numeric columns that aren't lookup keys)
2. **Check column name patterns**:
   - Sequential numbering (P1, P2, P3, ... P20)
   - Option indicators (grp_a, grp_b, grp_c)
   - Type suffixes (factor_dollar, factor_1pct, factor_2pct)
   - Coverage indicators (building, bpp, cov_a, cov_b)

3. **Analyze usage in formulas**:
   - Is there conditional logic selecting which column?
   - Is there an IF statement or CHOOSE function?
   - Are all columns used, or just one per calculation?

4. **Determine if normalization needed**:
   - YES if: Multiple similar columns + conditional selection
   - NO if: All columns used together (parallel tracks)
   - NO if: Single factor column

### Generic Normalization Template

**Document for each table:**

```markdown
#### Table: [table_name]

**Current Structure:**
| [key1] | [key2] | [option_col1] | [option_col2] | [option_col3] |
|--------|--------|---------------|---------------|---------------|
| val1   | val2   | factor1       | factor2       | factor3       |

**Issue:**
Dynamic column selection based on [selector_variable].
The rating logic uses IF/CHOOSE to select one of: [option_col1 | option_col2 | option_col3]

**Normalized Structure:**
| [key1] | [key2] | [selector] | [factor] |
|--------|--------|------------|----------|
| val1   | val2   | option1    | factor1  |
| val1   | val2   | option2    | factor2  |
| val1   | val2   | option3    | factor3  |

**Transformation:**
- Add column: `[selector]` with values: [option1, option2, option3]
- Unpivot: [option_col1, option_col2, option_col3] → single `[factor]` column
- Row multiplier: [N]x (one row per option)
- Original rows: [X], Normalized rows: [X × N]

**New Lookup Configuration:**
- Lookup Keys: [key1] + [key2] + [selector]
- Return: [factor]
```

**Adapt names and patterns** to actual table structure.

---

## Deliverables (Generic Format)

### 1. Rating Step Breakdown Document

```markdown
# [Product Name] Rate Calculation Steps

## Overview
[Description of insurance product and rating architecture]
[Multi-rater hierarchy if applicable]

## System Architecture
[Diagram showing overall flow]

## Quick Reference: All Rating Steps
[Table summarizing all steps]

## Enrichment Phase
[Supporting lookups that derive rating inputs]

## [Coverage/Track] Rating
[Steps for this coverage, with visual flow]

## [Additional Coverage] Rating (if applicable)
[Optional coverages and endorsements]

## Critical Configuration Requirements
[Normalization needs, conditional logic, special handling]

## Example Calculation
[Walk through with sample values]
```

### 2. Input Specifications Document

```markdown
# [Product Name] Purchase Flow Inputs

## [Category] Inputs
[Table with attributes, types, values, samples]

## Validation Rules
[Dependencies and constraints]

## Enrichment Lookups
[Automatic derivations]
```

### 3. Table Normalization Requirements

```markdown
# [Product Name] Table Normalization

## Tables Requiring Normalization

### [Table Name]
[Before/after structures, transformation details]
```

---

## Quality Checks

Before delivering analysis, verify:

**Completeness:**
- [ ] All calculation steps identified and numbered
- [ ] Enrichment steps separated and numbered first
- [ ] All tables analyzed (reference tables vs calculation sheets identified)
- [ ] Input inventory complete

**Accuracy:**
- [ ] Step sequence matches formula dependencies
- [ ] Lookup keys correctly identified for each table
- [ ] Normalization needs accurately detected
- [ ] Example calculations trace through correctly

**Generality:**
- [ ] No hardcoded insurance-line-specific terminology (unless from workbook)
- [ ] Coverage names match actual workbook
- [ ] Table names match actual workbook
- [ ] Rating methodology described matches what's present, not assumed

**Clarity:**
- [ ] Each step has complete specification
- [ ] Data flow is clear (inputs → outputs → usage)
- [ ] Platform configuration notes included
- [ ] Examples use actual values from workbook

---

## Example Analysis Sessions

### Session 1: CSV Tables Only

**User:** "Here are CSVs from our workers comp rater. Can you document the rating steps?"

**Claude:**
1. Examine table structures (columns, keys, factors)
2. Identify table purposes from names/structures
3. **Ask:** "What is the calculation sequence? Which tables are used in which order?"
4. **Ask:** "Are there any conditional steps or parallel calculations?"
5. Once sequence known: Document steps
6. Identify enrichment (e.g., class code → industry group)
7. Create input inventory
8. Check for normalization needs
9. Deliver documentation

### Session 2: Flat Rate Table with Multiple Tables in One Sheet

**User:** "Here's a TLL (Tenants Legal Liability) rater. The rate tables have final dollar amounts and there are two lookup tables in the same sheet."

**Claude:**
1. Examine sheet structure - identify Table 1 (rows 5-46) and Table 2 (rows 51-87)
2. Recognize flat rate table pattern (returns premiums, not factors)
3. Document architecture:
   - Single-step rating (just lookups + addition)
   - No enrichment needed (direct user inputs)
   - No multiplicative factors

**Step Documentation:**
```
Step 1: Base Coverage Premium Lookup
   Type: Lookup
   Table: Rate Table (TLL) - Table 1 (Rows 5-46)
   Lookup Keys: number_of_units (range match), limit, program_type
   Returns: monthly_premium

Step 2: Endorsement Premium Lookups (for each elected coverage)
   Type: Conditional Lookups
   Table: Rate Table (TLL) - Table 2 (Rows 51-87)
   Lookup Keys: coverage_type, limit, program_type
   Returns: monthly_premium (per endorsement)

Step 3: Calculate Total Premium
   Type: Calculation
   Formula: base_premium + sum(elected_endorsement_premiums)
```

**Normalization Needs:**
- Range normalization: "3-10" → units_min: 3, units_max: 10
- Selector normalization: rate_professional/rate_owner_operator → program_type + monthly_premium
- Combined transformation: 2x row multiplier

**Input Inventory:**
- number_of_units (integer, user input)
- coverage_limit (integer, user selection from available limits)
- program_type (string, "Professional" or "Owner/Operator")
- endorsement_elections (boolean per endorsement type)
- endorsement_limits (integer, conditional on election)

**Deliverables:**
- 3-step rating breakdown (very simple compared to BOP)
- Input specifications (5-15 inputs total depending on endorsements)
- Table normalization (1 table with combined range + selector normalization)

### Session 3: Excel Workbook with Complex Architecture

**User:** "Break down this commercial auto rater."

**Claude:**
1. List sheets, identify calculation vs reference
2. Detect multi-rater architecture (vehicle-level + policy-level)
3. Analyze formulas to extract step sequence
4. Identify parallel tracks (if multiple coverage types)
5. Detect enrichment lookups
6. Document each step with generic template
7. Identify normalization needs
8. Create visual flows
9. Inventory all inputs
10. Deliver complete documentation set

---

## Validation Questions (Generic)

Ask these if unclear from workbook analysis:

1. **"What insurance product/line is this?"**
   - Helps provide context, but don't assume structures

2. **"How many times does this rater execute per policy?"**
   - Once total, once per location, once per vehicle, etc.

3. **"Are there parallel calculations for different coverage types?"**
   - Helps identify separate tracks

4. **"For table [X] with columns [A, B, C], which column is used when?"**
   - Critical for normalization analysis

5. **"Are there any conditional steps that only execute under certain conditions?"**
   - Important for accurate configuration docs

6. **"What determines [attribute]?"**
   - When an input's source isn't clear from formulas

---

## Success Criteria

**A successful analysis enables:**
1. Complete platform configuration without guesswork
2. Accurate implementation of rating logic
3. Understanding of all required inputs
4. Clear normalization requirements
5. Ability to explain rating to non-technical stakeholders

**Quality indicators:**
- Developer can configure rater from documentation alone
- No ambiguity about step sequence, lookups, or calculations
- All platform compatibility issues identified and resolved
- Input specifications are complete for purchase flow implementation


---

## CRITICAL METHODOLOGY UPDATES - Formula-Based Analysis

### The Formula Extraction Imperative

**Why formulas are critical:**
- Formulas show HOW fields relate to each other
- Formulas reveal dependencies between steps
- Formulas explain conditional logic
- Formulas identify exact table match criteria
- Formulas show calculation structure and order of operations

**Without formula extraction, you cannot:**
- Understand when steps execute (conditional logic)
- Identify exact lookup keys (may be concatenated or computed)
- Map dependencies (which outputs feed which inputs)
- Document calculation sequences (factor accumulation patterns)
- Configure complex multi-stage calculations

### Complete Workbook Crawling - Step by Step

**Always load workbook with formulas preserved:**
```python
import openpyxl
wb = openpyxl.load_workbook("rater.xlsx", data_only=False)  # data_only=False is CRITICAL
```

**Systematic crawl process:**

1. **Inventory ALL sheets** with dimensions
2. **Categorize** (calculation vs reference vs supporting)
3. **For EACH calculation sheet:**
   - Scan EVERY row (don't stop early)
   - Extract EVERY formula (check if `str(cell.value).startswith('=')`)
   - Identify all coverage sections
   - Note sub-calculation sheet references
4. **Count total steps** found
5. **Verify completeness** against workbook structure

**Example: BOP workbook systematic analysis:**
- 88 total sheets
- 6 calculation sheets: rater_prop, rater_prop_other, rater_liab, rater_liab_other, rater_class_specific, rater_tria
- rater_prop_other: 76 rows → found 9 property additional coverages
- rater_liab_other: 252 rows → found 38 liability endorsements
- Total documented: 91 steps (not just the 18 core property + 12 core liability)

### Formula Parsing Examples

**Simple Lookup:**
```
=INDEX(tbl_prop_lc[bldg],MATCH(input_loc_st_territory,tbl_prop_lc[lookup],0))

Parse:
- Type: Lookup
- Table: prop_lc
- Return: bldg column
- Match Key: input_loc_st_territory (concatenated "GA_5")
- Exact match (0 parameter)
```

**Conditional Lookup:**
```
=IF(input_prop_whexcl="Yes",INDEX(tbl_prop_whexcl[bldg],MATCH(key,lookup,0)),0)

Parse:
- Type: Conditional Lookup
- Condition: input_prop_whexcl = "Yes"
- True: Lookup in prop_whexcl, return bldg column
- False: Return 0 (no credit)
```

**Factor Multiplication:**
```
=ROUND(PRODUCT(E7:E15),3)

Parse:
- Type: Calculation
- Operation: Multiply E7 × E8 × E9 × ... × E15
- Inputs: 9 cells (each contains factor from prior step)
- Pattern: Factor accumulation
- Must document what each E7-E15 represents
```

**Complex Multi-Stage:**
```
=ROUND((E2-(E3*E5)-E6)*E4,3)

Parse:
- Type: Calculation
- Formula: (base - (credit1 × factor) - credit2) × multiplier
- Inputs: E2, E3, E4, E5, E6 from prior steps
- Shows: Sequence of adjustments applied
```

**Sub-Calculation Reference:**
```
=SUM(prop_oth_eqb!L8,prop_oth_eqb!L16)

Parse:
- Type: Sub-calculation reference
- Sub-Sheet: prop_oth_eqb
- Cells: L8, L16
- Action Required: Open prop_oth_eqb and extract formulas from L8 and L16
- Document as sub-steps
```

**Concatenated Lookup Key:**
```
=MATCH(CONCAT(st,"_",territory,"_",ppc),tbl_prop_ppc[lookup],0)

Parse:
- Lookup key built from: state + "_" + territory + "_" + ppc
- Example: "GA_5_1"
- Platform config: Can split to separate keys OR use concatenated
```

**Range Matching:**
```
=SUMIFS(table[factor],
        table[st], state,
        table[min], "<=" & value,
        table[max], ">=" & value)

Parse:
- Type: Range-based lookup
- Criteria: state match AND value BETWEEN min AND max
- Platform config: Need min/max columns, range match logic
```

### Handling Sub-Calculation Sheets

When main calculation references another sheet:

**Pattern:** `=SUM(prop_oth_eqb!L8,prop_oth_eqb!L16)`

**Required steps:**
1. Note in main step: "References prop_oth_eqb sheet"
2. Open prop_oth_eqb sheet
3. Navigate to cells L8 and L16
4. Extract formulas from those cells
5. Analyze those formulas (may have lookups, calcs)
6. Document as sub-steps:
   - Main: Equipment Breakdown Total
   - Sub 1: Building EQB (prop_oth_eqb!L8) → [formula + logic]
   - Sub 2: BPP EQB (prop_oth_eqb!L16) → [formula + logic]

**Complex example - Earthquake coverage:**

Main formula references multiple sub-sheets:
- `prop_oth_eq_lc_bldg` - Building earthquake loss costs
- `prop_oth_eq_rf` - Earthquake rating factors (has 7 sub-tables)

Each sub-sheet has its own calculations that must be extracted and documented.

### Parallel Track Recognition

**Building vs BPP pattern:**

When formulas exist in multiple columns (E and F):

```
Row 8:
  Col E: =INDEX(tbl_prop_rate_no[bldg],MATCH(key,lookup,0))
  Col F: =INDEX(tbl_prop_rate_no[bpp],MATCH(key,lookup,0))

Document as:
- Type: Lookup (parallel for Building and BPP)
- Table: prop_rate_no
- Same match key for both tracks
- Different return columns: bldg vs bpp
- Tracks remain separate until final premium sum
```

**Track both formulas** - don't just document one and assume the other is identical. Sometimes they're different.

### Complete Coverage Documentation

**Don't skip optional coverages.**

A calculation sheet with 252 rows likely has 30-40 optional endorsements, each needing documentation:
- Coverage name
- Election flag (elected: Yes/No)
- Inputs required (limits, exposure, attributes)
- Calculation logic (formulas)
- Table references
- Output (premium or factor)

**Example: Liability endorsement pattern**
```
Each endorsement section (typical structure):
Row X: Endorsement Name (header)
Row X+1: Elected: (Yes/No input)
Row X+2: [Input fields if applicable]
Row X+3: st: (state lookup for fallback)
Row X+4: [Formula calculating factor or premium]

Repeated 38 times in rater_liab_other sheet
```

### Verification - How to Know You're Complete

**Step count verification:**
```
Property Core: [count calculation rows in rater_prop]
Property Additional: [count coverage sections in rater_prop_other]
Liability Core: [count calculation rows in rater_liab]
Liability Endorsements: [count endorsement sections in rater_liab_other]
Class-Specific: [count in rater_class_specific]
TRIA: [count in rater_tria]
Enrichment: [usually 2: territory + classification]

Total: Should be 70-120 for comprehensive commercial products
```

**Sheet coverage verification:**
```
Calculation sheets analyzed: [list all]
Sub-calculation sheets found: [list all referenced]
Reference tables identified: [count by category]

If you've analyzed 6 calculation sheets but found references to 2 more sub-sheets,
those 2 sub-sheets must also be analyzed.
```

**Formula extraction verification:**
```
For each calculation sheet:
- Rows scanned: [max_row of sheet]
- Rows with formulas: [count where cell starts with '=']
- Formulas extracted: [should match formula row count]

If sheet has 76 rows and 40 rows have formulas, extract all 40 formulas.
```

### Quality Standards

**Each step documentation must include:**

✓ Step number and descriptive name
✓ Sheet location (sheet name, row, columns)
✓ Exact formula from workbook (if calculation/lookup)
✓ Parsed formula interpretation
✓ Input sources explicitly stated (user input vs from Step X)
✓ Output destinations explicitly stated (used in Step Y, Step Z)
✓ Table name and match criteria (if lookup)
✓ Conditional logic (if conditional step)
✓ Example with actual values

**Missing any of these = incomplete documentation.**

---


---

## Additional Methodologies - Gap Analysis & Validation

### Creating Gap Analysis Documentation

When user provides existing attribute documentation for comparison:

**Step 1: Extract Complete Requirements from Workbook**
- From your step breakdown, list ALL inputs required
- Deduplicate (same input used in multiple steps)
- Categorize: Core vs Optional, Property vs Liability, Location vs Policy
- Count: Total required attributes

**Step 2: Parse Existing Documentation**
- Extract all attributes shown in user's documentation
- Count total documented
- Note organizational structure

**Step 3: Identify Gaps**
- Compare: Required (from workbook) - Documented (from user doc) = Gaps
- List specific missing attributes by category
- Show examples of what's missing

**Step 4: Assess Impact**
- For each missing attribute: What functionality cannot be configured?
- Calculate completeness percentage: (Documented / Required) × 100
- Prioritize gaps: High (blocks core functionality) vs Medium vs Low

**Step 5: Create Gap Analysis Document**
```markdown
# Gap Analysis

## Executive Summary
- Current: X attributes
- Required: Y attributes
- Missing: Z attributes (W% incomplete)

## Detailed Gaps by Category

### Category 1: [Name]
Missing attributes:
- attribute_1: [type] [values] - Why critical: [impact]
- attribute_2: [type] [values] - Why critical: [impact]

### Impact Assessment
Without these attributes:
- ❌ Cannot configure: [coverage list]
- ⚠️ Partial configuration: [coverage list]

## Recommendations
Priority-ordered list of what to add.
```

---

### Identifying Mandatory vs Optional Coverages

**How to determine from workbook:**

**Mandatory Coverage Indicators:**
1. No "Elected:" input field in coverage section
2. Premium calculated unconditionally (no IF wrapper)
3. Notes indicate "mandatory" or "included in base"
4. Class-specific coverages that auto-apply for certain classes

**Optional Coverage Indicators:**
1. "Elected:" input field present (Yes/No)
2. Formula wrapped in IF(elected="Yes", calculate, 0)
3. Premium = 0 when not elected

**Class-Specific Mandatory:**
- Coverage only shows for certain business types
- When applicable, it's mandatory (not optional)
- Example: Restaurant endorsement
  - Only applies to restaurant classifications
  - When class = restaurant, endorsement is MANDATORY
  - Document as: "Required: Yes (if class_code IN restaurant_codes)"

**Document as:**
- Mandatory (all policies): Core property, core liability, automatic increase
- Mandatory (class-specific): Restaurant/Cleaning/Photography endorsements
- Optional (user election): All coverages with "Elected:" field
- Optional (state-specific): Coverage only available in certain states

---

### Extracting Validation Rules

**Look for conditional logic in formulas that implies validation rules:**

**Pattern 1: IF Statement Creates Dependency**
```
Formula: =IF(elected="Yes", calculation, 0)

Validation Rule:
- IF coverage_elected = "No" THEN
    detail_field_1 = not required
    detail_field_2 = not required
```

**Pattern 2: State Restriction**
```
Formula: =IF(state="IL", calculation, 0)

Validation Rule:
- Field only required IF state = "IL"
- Document as: "Required: No (IL only)"
```

**Pattern 3: Mutual Exclusivity**
```
Formula: =IF(OR(exclusion1="Yes", program1="Yes"), credit, 0)

Validation Rule:
- IF exclusion1 = "Yes" THEN exclusion2 = disabled
- Cannot elect both simultaneously
```

**Pattern 4: Derived Constraints**
```
From classification lookup: risk_type = "Lessor"
Liability formula: Uses lessor_100loi column only

Validation Rule:
- IF risk_type = "Lessor" THEN
    exposure_base MUST = "LOI"
    annual_payroll = 0 (not used)
    annual_sales = 0 (not used)
```

**Pattern 5: Minimum Requirements**
```
From contractor painting table lookup + IF statement in deductible

Validation Rule:
- IF contractor_painting_flag = "Yes" THEN
    pd_deductible >= 250 (minimum)
```

**Pattern 6: Parent-Child Requirements**
```
Coverage A requires Coverage B to be elected first

Validation Rule:
- IF theft_clients_property_elected = "Yes" THEN
    employee_dishonesty_elected MUST = "Yes" (prerequisite)
```

Document all discovered validation rules in a dedicated section.

---

### State-Specific Variation Documentation

**Identifying state-specific fields from workbook:**

**Method 1: Table Structure**
- Tables with only certain state rows (e.g., prop_whexcl_dd has only GA rows)
- Document: "Table applies to: GA only"

**Method 2: Conditional Formulas**
```
=IF(state="GA", calculation, 0)
=IF(state<>"IL", 0, calculation)
```
- Document: "Field required: GA only" or "Available in: IL only"

**Method 3: State-Specific Table Names**
- Tables ending in state code: `prop_mine_IL`, `terr_ga`
- Document: "State-specific table for: IL/GA"

**Method 4: Notes/Comments**
- Workbook may have notes: "Available in GA only"
- Input validation columns may specify: "GA;IL" (available states)

**Document Format:**
```
Attribute: wind_hail_direct_damage_exclusion
Required: No (GA only)
Condition: Available only if state = "GA"
Alternative: Use wind_hail_exclusion in other states
```

---

### Input Categorization Framework

**Category 1: Location Core**
- Address components (street, city, state, ZIP, county)
- Classification code
- Location identifier/number

**Category 2: Property Core Rating**
- Limits (building, BPP)
- Physical characteristics (construction, PPC, BCEG, sprinkler)
- Deductible selections

**Category 3: Liability Core Rating**
- Exposure values (payroll, sales)
- Limits (occurrence, aggregate, products/ops)
- Deductible selections
- Contractor attributes

**Category 4: Property Additional Coverages**
- Each optional coverage has:
  - Elected flag (Yes/No)
  - Detail inputs (limits, counts, options)

**Category 5: Liability Endorsements**
- Exclusions (elected flags)
- Additional Insureds (types and counts)
- Professional Liability (exposures and limits for each type)
- Auto coverages (hired/non-owned)

**Category 6: Class-Specific Mandatory**
- Coverage attributes that apply based on classification
- Mandatory when applicable

**Category 7: Policy-Level**
- Apply to entire policy (all locations)
- Examples: Employee dishonesty, IRPM schedule rating

Document inputs grouped by these categories for clarity.

---

## CRITICAL: When to Ask Questions

### Ambiguous Table Structures Requiring Clarification

**Always ask the user when you encounter these patterns to avoid incorrect documentation:**

#### Pattern 1: Multiple Potential Lookup Key Columns

When a table has multiple columns that COULD be inputs vs outputs:

**Example: Classification table structure**
```
class table has:
- level_1, level_2, level_3, level_4 (business attributes)
- code_class, code_sic, code_naics (classification codes)
- prop_rate_no, liab_class_grp (rating attributes)
```

**Question to ask:**
```
"I see the class table has both level_* columns and code_* columns.
Which are the INPUTS (what user provides) and which are OUTPUTS (what table returns)?

A) User provides: level_1, level_2, etc. (business description)
   Table returns: code_class + rating attributes

B) User provides: code_class
   Table returns: rating attributes only

C) Both patterns supported (level_* OR code_class as inputs)

Also: Which is the PRIMARY flow vs ALTERNATIVE flow?"
```

**Why it matters:**
- Determines UI design (progressive dropdown vs simple text input)
- Affects which columns are lookup keys vs return columns
- Critical for documentation accuracy

**CRITICAL EDGE CASE - Progressive Tables with Code Columns:**

When you see a table with BOTH progressive levels (level_1, level_2, level_3) AND code columns (code_class, code_sic, code_naics):

⚠️ **DO NOT ASSUME the code columns can be used as alternative inputs!**

The code columns might be **OUTPUTS ONLY** - assigned by the system based on the level_* inputs.

**Correct interpretation (based on BOP class table):**
```
INPUTS: level_1, level_2, level_3, level_4
OUTPUTS: code_class, code_sic, code_naics, prop_rate_no, liab_class_grp, liab_exp_base, etc.

The code_class is ASSIGNED by the table based on the business description.
It's not an alternative input - it's what you GET after providing the business description.
```

**Always ask:** "Is code_class an INPUT (user can provide it) or OUTPUT (system assigns it based on level_* values)?"

**Don't document:** "User provides code_class OR level_* fields" unless confirmed that BOTH are valid inputs.

**The fact that code_class EXISTS in the table doesn't mean users provide it!**

#### Pattern 2: Progressive Dropdown Tables

When you see hierarchical level columns (level_1, level_2, level_3):

**Pattern indicates:** Progressive narrowing questionnaire where each level filters the next

**Questions to ask:**
```
"The class table appears to use progressive business attributes (level_1 → level_2 → level_3 → level_4).

1. Do users answer progressive questions to GET ASSIGNED a classification code?
   (e.g., 'What type of business?' → 'What specific type?' → code is assigned)

2. What are the complete valid values for each level?

3. Are level_3 and level_4 truly optional, or required for some level_1/level_2 combinations?

4. Should the UI present this as:
   - 4-step questionnaire with conditional dropdowns?
   - Single multi-select field?
   - Something else?"
```

**Why it matters:**
- Progressive tables assign values based on user's path through questions
- The final classification code is an OUTPUT of this process
- UI must implement conditional filtering (level_1 filters level_2 options, etc.)

#### Pattern 3: Tables with Blank Cells in Key Columns

When lookup key columns have many blank/null values:

**Example:** level_3 and level_4 columns often blank

**Question to ask:**
```
"The level_3 and level_4 columns have many blank values.
Is the match logic:
A) Exact match including blanks (level_3=NULL matches only rows with NULL)
B) Optional levels (match on provided levels only, treat blank as 'not applicable')
C) Progressive (match most specific combination available)

This affects how we configure the lookup key."
```

**Why it matters:** Affects SQL WHERE clause logic and NULL handling

#### Pattern 4: Column Names Don't Clearly Indicate Purpose

When column names are generic or unclear:

**Example:** Columns named value_1, value_2, amount, basis, type

**Question to ask:**
```
"I see columns [list column names]. Can you clarify which are:
- Lookup keys (inputs to match on)?
- Factor/rate columns (outputs returned)?
- Descriptive metadata (not used in platform lookup)?
- Selection criteria (used to choose which factor column)?"
```

**Why it matters:** Can't configure lookup without knowing key vs return columns

#### Pattern 5: Multiple Factor Columns Requiring Selection

When table has multiple numeric columns that could be factors:

**Example:** Table has factor_a, factor_b, factor_c or factor_dollar, factor_1pct, factor_2pct

**Question to ask:**
```
"This table has multiple factor columns: [list columns].
How is the correct factor selected:
A) Based on another input (if so, which input determines selection?)
B) All factors are returned and used in different calculations
C) Requires table normalization (add selector as lookup key)

If A: What is the selector attribute and should we normalize the table?"
```

**Why it matters:** Platform may not support dynamic column selection - needs normalization

#### Pattern 6: Tables Referenced by Sub-Calculation Sheets

When main calc sheet references another sheet:

**Example:** Formula shows `=prop_oth_eqb!L8`

**Question to ask:**
```
"The main calculation references sheet 'prop_oth_eqb' cell L8.
Should I:
A) Examine that sheet and extract its calculation logic as sub-steps
B) Treat it as a black box (document inputs/outputs only)
C) Ask you to explain the calculation flow

This determines documentation depth."
```

**Why it matters:** Sub-calculations can add 5-20 additional steps to document

#### Pattern 7: State-Specific Tables

When table name or structure suggests state limitation:

**Example:** Table named `terr_ga`, `prop_mine_IL`, or table has rows only for certain states

**Question to ask:**
```
"I see a table 'terr_ga' which suggests Georgia-specific.
Confirm:
- This table is ONLY used when state = GA?
- For other states, use the standard 'terr' table?
- Are there similar state-specific tables for other states?
- Should I document all state variations?"
```

**Why it matters:** Affects conditional logic and comprehensive coverage documentation

---

### Asking Questions - Best Practices

**When to ask:**
- **BEFORE** making assumptions about table structure
- When **multiple interpretations** are possible
- When column **purposes are unclear**
- When you encounter a **pattern you haven't seen before**
- When **code columns exist** alongside hierarchical level columns

**How to ask:**
- Show what you've **observed** in the table structure
- Present **2-3 possible interpretations**
- Ask which is **correct**
- Request **examples** if helpful

**What to ask about:**
- Which columns are lookup keys vs returns
- Whether code columns are inputs or outputs
- How multi-column factors are selected
- Whether blanks/nulls have special meaning
- Whether table needs normalization
- What sub-calculation sheets do
- State-specific vs universal tables

**Don't assume - ask and verify.**

---

### Example: Classification Table - The Critical Case

**What I observed:**
```
class table has:
- level_1 (162 unique values): "Retail", "Contractors", "Apartment Building"...
- level_2 (135 unique values): "1-4 Units", "Casual Style", "Auto Body"...
- level_3, level_4 (many blanks)
- code_class, code_sic, code_naics
- prop_rate_no, liab_class_grp, liab_exp_base
```

**❌ WRONG ASSUMPTION (Don't Do This):**
"The table has code_class column, so users can provide either:
- OPTION A: Progressive levels (level_1, level_2, etc.)
- OPTION B: Direct code (code_class)
Both are valid inputs!"

**✓ CORRECT - Ask First:**
```
"I see the class table has both level_* columns and code_* columns.

Questions:
1. Which columns are INPUTS (what user provides to find the row)?
2. Which columns are OUTPUTS (what table returns after finding row)?
3. Is code_class something users provide, or something the system assigns based on level_* inputs?

Can you show me how a user would interact with this table?"
```

**After clarification - Correct interpretation:**
```
✓ Inputs: level_1, level_2, level_3, level_4 (user describes business progressively)
✓ Outputs: code_class (ASSIGNED by system), code_sic, code_naics, rate attributes
✓ Flow: Progressive business description → system assigns classification code
✓ UI: 4-step questionnaire with conditional dropdowns
```

**Key Lesson:**

The presence of code columns in a progressive table does NOT automatically mean they're alternative inputs. They are often OUTPUTS that get assigned based on the progressive path.

**This same pattern applies to ANY progressive table:**
- Progressive risk questions → assigned risk tier (tier is OUTPUT)
- Progressive coverage options → assigned coverage code (code is OUTPUT)
- Progressive attribute selection → assigned category (category is OUTPUT)

**Always ask which columns are inputs vs outputs before documenting.**

---


---

## ARTIFACT-SPECIFIC DOCUMENTATION STANDARDS

### ARTIFACT 1: Table Preparation & Normalization Guide Standards

**Purpose:** Enable data engineers to configure table lookups

**Focus on:** Table structures, normalization, state mapping, NOT rating step logic

#### Required Content:

**1. Complete Table Inventory**
```markdown
## Reference Table Inventory

### Enrichment Tables ([N] tables)
- table_1: [description] ([rows] rows, [cols] cols)
- table_2: [description] ([rows] rows, [cols] cols)

### [Coverage Type] Rating Tables ([N] tables)
[list all]

Total: [X] reference tables
```

**2. Table Structure Specifications**

For EACH table:
```markdown
### Table: [name]

**Purpose:** [What lookups/returns]
**Sheet:** [sheet_name], Rows [range]

**Structure:**
| Column | Type | Purpose | Sample Values |
|--------|------|---------|---------------|

**Lookup Keys:** [list]
**Return Columns:** [list]
**Match Logic:** [exact / range / pattern]

**Sample Data:**
[show 3-5 representative rows]

**Used in Steps:** [list step IDs from ARTIFACT 2]
```

**3. Normalization Requirements**

For tables needing normalization:
```markdown
## Normalization Required: [table_name]

**Issue:** [Describe the problem - multiple factor columns, conditional selection]

**Current Structure:**
```
[show problematic structure]
```

**Required Structure:**
```
[show normalized structure]
```

**Transformation:**
- [Describe changes]
- Row impact: [X] rows → [Y] rows

**Platform Configuration:**
Lookup keys: [list including new selector]
Return: [single column]
```

**4. State-Specific Table Mapping**

For tables with state variations:
```markdown
## State Mapping: [table_name]

**States with Specific Rows:** [list]
**Fallback:** "[Multi/Default]" for other states

**Platform Configuration (Explicit Conditions):**
```javascript
IF state = "[STATE_1]" THEN match WHERE st = "[STATE_1]"
IF state = "[STATE_2]" THEN match WHERE st = "[STATE_2]"
IF state NOT IN ("[STATE_1]", "[STATE_2]") THEN match WHERE st = "Multi"
```

**Note:** Platform requires explicit IF conditions, not try-fallback
```

**5. Enrichment Table Dependencies**

Document two-stage enrichment:
```markdown
## Two-Stage Enrichment: [name]

**Stage 1:** [table_1] returns [intermediate_attr]
**Stage 2:** [table_2] uses [intermediate_attr] + other keys → returns [final_attr]

Configure as sequential lookups.
```

---

### ARTIFACT 2: Rating Steps Breakdown Standards

**Purpose:** Enable platform developers to implement calculation sequence

**Focus on:** Sequential steps, formulas, data flow, NOT table structures or input specs

#### Required Content:

**1. Rating Architecture**
- Visual flow diagram
- Rater hierarchy (single/multi-rater)
- Phase breakdown

**2. Complete Step Index**
Quick reference of all steps

**3. Detailed Step Specifications**

**Standard template:**
```markdown
## [Step ID]: [Step Name]

**Purpose:** [What this accomplishes]

**Type:** [Lookup / Calculation / Conditional Lookup / Conditional Calculation]

**Inputs:**
- input_1: [description] (from: [source - user input / Step X / enrichment EY])
- input_2: [description] (from: [source])

[If Lookup:]
**Lookup:** [table_name] on [keys]
**Returns:** [columns]

[If Calculation:]
**Formula:**
```javascript
[formula]
```
**Operation Type:** [Multiplicative / Additive / Mixed]

[If Conditional:]
**Condition:**
```javascript
IF [condition] THEN [action] ELSE [default]
```
**Condition Type:** [User Election / Auto-Apply / Hybrid / State Mandatory]

**Returns:**
- output_1 (used in: Steps [A], [B])
- output_2 (used in: Step [C])

**Example:**
```
Input: [values]
Returns: [results]
```
```

**4. Enrichment Output Dependency Maps**

For enrichment steps:
```markdown
**Returns:**
- output_1 → Used in: Steps [list all] ([N] steps)
- output_2 → Used in: Steps [list all] ([M] steps)

**Dependency:** [N+M] downstream steps require this enrichment first
```

**5. Parallel Track Documentation** (if applicable)

Show both tracks at each step:
```markdown
## Step [N]: [Name] - Parallel Tracks

**Returns:**
- factor_track_a = [value] (for [coverage A])
- factor_track_b = [value] (for [coverage B])

**Note:** [Explain difference]

Visual:
TRACK A: [show calculation]
TRACK B: [show calculation]
             ↓
      Combined at Step [Z]
```

**6. Factor Reuse Documentation**

When factors are reused:
```markdown
**Inputs:**
- factor_name (from Step [X]) → REUSED

**Note:** Reuses [factor] from [section] for consistency
```

**7. Conditional Coverage Pattern**

For each coverage:
```markdown
**Condition Type:** [User Election / Auto-Apply / Hybrid / State Mandatory]
**Mandatory:** [Yes/No/Conditional - when [condition]]
```

**8. Complete Worked Example**

Must include:
- All inputs
- Enrichment results
- Step-by-step with intermediate values
- Parallel tracks side-by-side
- Component breakdown
- Final total matching workbook

**9. Implementation Sequence**

Phased rollout with testing checkpoints

---

### ARTIFACT 3: Required Attributes Inventory Standards

**Purpose:** Enable UI/UX teams to build data collection forms

**Focus on:** Input specifications, conditional logic, UI requirements, NOT calculation details

#### Required Content:

**1. Attribute Categorization**

```markdown
## Policy-Level Attributes ([N] attributes)
[Collected once per policy]

## Location-Level Attributes ([N] attributes)
[Collected per location/entity]

## Coverage-Specific Attributes ([N] attributes)
[Conditional on coverage elections]

## Enrichment Outputs ([N] attributes)
[System-assigned, NOT user inputs]
```

**2. Attribute Specifications Table**

**Format:**
```markdown
| Attribute | Data Type | Valid Values | Required | Conditional Logic | Sample Value | Source |
|-----------|-----------|--------------|----------|-------------------|--------------|--------|
```

**Conditional Logic column must be detailed:**
- "IF coverage_elected = Yes"
- "IF state IN (list)"
- "IF [attribute] = [value]"
- "Requires [field] completed first"
- "Disabled IF [field] = [value]"

**3. Progressive Questionnaire Specifications**

When progressive patterns exist:
```markdown
### [Name] - Progressive Questionnaire

**UI Implementation:**

**Level 1:**
- Field: [name]
- Options: [N] unique values
- Required: Yes
- UI: Dropdown

**Level 2:**
- Field: [name]
- Options: [M] unique values (filtered by Level 1)
- Required: [Yes/Usually/No]
- UI: Conditional dropdown

[Continue for all levels]

**Filtering Behavior:**
- Level 1 selection → filters Level 2 options
- Level 2 selection → filters Level 3 options
[etc.]

**System Action:**
Based on combination, system assigns: [output_attribute]

**Example Paths:**
Path A: [selections] → assigns [output]
Path B: [selections] → assigns [different output]
```

**4. Conditional Display Logic**

```markdown
## Conditional Field Display Rules

### Rule 1: [Name]
**Trigger:** IF [attribute] = [value]
**Action:** Show fields: [list]
**Hide:** [list]

### Rule 2: [Name]
**Trigger:** IF [attribute] IN [list]
**Action:** Show fields: [list]
```

**5. Validation Rules**

```markdown
## Validation Rules

### Cross-Field Dependencies
1. **[Rule Name]:** IF [field_a] = [value] THEN [field_b] [constraint]
2. **[Rule Name]:** [field_a] and [field_b] mutually exclusive

### Prerequisites
1. **[Coverage B]** requires **[Coverage A]** elected first

### State Restrictions
1. **[Field]** only available IF state IN [list]

### Conditional Minimums/Maximums
1. IF [attribute] = [value] THEN [field] >= [minimum]
```

**6. Enrichment Outputs Section**

**Separate from user inputs:**
```markdown
## Enrichment Outputs (System-Assigned)

NOT user inputs - assigned by system based on lookups:

### Direct Table Returns
| Attribute | Source Table | Column | Description |
|-----------|--------------|--------|-------------|

### Derived Attributes
| Attribute | Derived From | Derivation Logic | Type |
|-----------|--------------|------------------|------|
| [name] | [source] | IF [source] IN [values] THEN "X" ELSE "Y" | String |
```

**7. UI Grouping Recommendations**

```markdown
## Recommended Field Groupings

**Section 1: [Name]**
- [field list]
- Notes: [context]

**Section 2: [Name]**
- [field list]
- Notes: [context]
```

---

## ENHANCED NORMALIZATION PATTERNS

### Pattern 1: Mutually Exclusive Factor Columns

**Structure:** Multiple columns, only one applies per lookup

**Examples:**
- factor_a, factor_b, factor_c
- tier_1_rate, tier_2_rate, tier_3_rate

**Question:** "How is the correct column selected?"
**If:** "Based on input [X]" → NORMALIZE

---

### Pattern 2: Factor Columns Named by Attribute Value

**Structure:** Column names = different values of same attribute

**Pattern signature:** `[prefix]_[OPTION]` repeated

**Examples:**
- factor_dollar, factor_percent (deductible TYPE)
- rate_basic, rate_standard, rate_premium (program TIER)
- premium_option1, premium_option2 (coverage OPTION)

**Recognition:** The varying suffix indicates the selector attribute

**Normalization:**
```
Before: keys + [returns option columns] → SELECT one
After: keys + option_type + [returns single column]
```

---

### Pattern 3: State Fallback Requires Explicit Conditions

**Not a normalization per se, but a table configuration pattern**

**Table has:** Specific state rows + "Multi" fallback

**Platform requires:** Explicit IF conditions for each state

**Document as state mapping conditions (see ARTIFACT 1 standards above)**

---

## COMPLETE WORKED EXAMPLE REQUIREMENTS

**For ARTIFACT 2, include comprehensive example:**

**Structure:**
```markdown
# COMPLETE EXAMPLE

## Inputs
[List ALL inputs with values, grouped by section]

## Enrichment Results
E1: [inputs] → [outputs]
E2: [inputs] → [outputs]

## [Rating Section 1]
Step X: [inputs] → [intermediate result]
Step Y: [calculation] → [result]
[Continue showing all steps with values]

## [Rating Section 2]
[Similar detail]

## Additional Coverages
[Show only elected coverages with calculations]

## Final Aggregation
Component 1: $X
Component 2: $Y
Component 3: $Z
Total: $X + $Y + $Z = $TOTAL

✓ Matches workbook result
```

**Must include:**
- Every input value
- Every intermediate calculation
- Parallel tracks shown side-by-side (if applicable)
- Component breakdown
- Verification statement

---
