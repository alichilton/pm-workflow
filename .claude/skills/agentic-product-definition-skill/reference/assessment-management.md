# Assessment Management Reference

This document covers workflows for managing product assessments in Surecraft, including setting default values and ensuring Notion documentation stays in sync with Admin Portal configuration.

## Overview

Assessments are evaluations or data points collected about parties, policies, or insurable objects during the quote/bind flow. They can have default values that apply across all locales (US states and territories).

## Workflow 1: Setting Assessment Default Values via CLI

### When to Use
- You have assessments in Admin Portal that need default values configured
- Default values are documented in an ROC attribute inventory or similar reference
- You need to apply defaults across all locales (ALL = 56 US states and territories)

### Prerequisites
- Notion database with assessment names, data types, and targets (party/policy/insurable_object)
- ROC attribute inventory with "Default (factor=1)" column mapping attributes to their neutral defaults
- Comparison document mapping Notion assessments to inventory attributes
- `product-configuration-cli` with nest-sandbox (or appropriate) profile configured

### Steps

#### 1. Query Notion for Assessment Details
Get assessment names, data types, targets, and current default values:

```bash
# Use Notion MCP to query the assessments database
# collection://your-assessment-db-id
```

Query for fields:
- Assessment Name (title)
- Data Type (Boolean, Integer, String, etc.)
- What is this assessment evaluating? (Party, Policy, Insurable Object)
- Default Value (current state)

#### 2. Map Assessments to Inventory Defaults
Using your comparison document (e.g., `bop-assessment-inventory-comparison.md`):

**Common Default Patterns:**
- **Boolean exclusions/endorsements** → `false` (not elected by default)
- **String descriptive fields** → Specific values like "Ungraded", "None", "Frame"
- **Integer counts** → `0` (no items by default)
- **String IDs/codes** → Usually no default (provided by user)

**Example Mappings:**
```
Notion Assessment          → Inventory Attribute    → Default Value
BCEG Grade                 → bceg                   → "Ungraded"
Wind/Hail Exclusion        → wind_hail_exclusion    → false
Swimming Pools             → pool_selected          → 0 (but note: inventory is BOOL, assessment is INT)
```

#### 3. Delete and Recreate Assessments with Defaults

The CLI doesn't support updating assessments in place. You must delete and recreate.

**Boolean Assessments (default: false):**
```bash
#!/bin/bash
PRODUCT_ID="82da0bcd-390e-45f7-ba7e-11b250f71806"
PROFILE="nest-sandbox"

# Policy-level boolean assessments
assessments=(
  "Wind/Hail Exclusion:policy"
  "Mold Exclusion:policy"
  "PFAS Exclusion:policy"
)

for item in "${assessments[@]}"; do
  IFS=':' read -r name target <<< "$item"
  echo "Processing: $name"

  product-configuration-cli -p $PROFILE assessments delete $PRODUCT_ID "$name"

  product-configuration-cli -p $PROFILE assessments create $PRODUCT_ID \
    --name "$name" \
    --target $target \
    --data-type BOOL \
    --default-value "false" \
    --locales ALL

  echo "---"
done
```

**String Assessments:**
```bash
# BCEG Grade (insurable_object, STR)
product-configuration-cli -p nest-sandbox assessments delete $PRODUCT_ID "BCEG Grade"

product-configuration-cli -p nest-sandbox assessments create $PRODUCT_ID \
  --name "BCEG Grade" \
  --target insurable_object \
  --data-type STR \
  --default-value "Ungraded" \
  --locales ALL
```

**Integer Assessments:**
```bash
# Swimming Pools (insurable_object, INT)
product-configuration-cli -p nest-sandbox assessments delete $PRODUCT_ID "Swimming Pools"

product-configuration-cli -p nest-sandbox assessments create $PRODUCT_ID \
  --name "Swimming Pools" \
  --target insurable_object \
  --data-type INT \
  --default-value "0" \
  --locales ALL
```

#### 4. Verify Default Values Were Set
```bash
# Check a few assessments to confirm
product-configuration-cli -p nest-sandbox assessments get $PRODUCT_ID "BCEG Grade" --json | \
  jq '{name: .data.name, default_value: .data.default_value_configs[0].default_value, locale_count: (.data.default_value_configs[0].locales | length)}'

# Should show:
# {
#   "name": "BCEG Grade",
#   "default_value": "Ungraded",
#   "locale_count": 56
# }
```

### Important Notes

**Environment Safety:**
- **Sandbox:** Confirm once before batch operations
- **QA:** Proceed if user intent is clear
- **Prod:** NEVER run without explicit user confirmation

**Data Type Mapping:**
- CLI supports: `STR`, `INT`, `DEC`, `BOOL`, `DT`
- Notion "List" type is NOT supported by CLI (handle separately or use STR)

**Boolean Values:**
- Use string `"false"` or `"true"` in CLI commands
- Admin Portal stores as actual boolean `false`/`true`
- Notion displays as "No"/"Yes" in sample values

**Locale Application:**
- `--locales ALL` = all 56 US states and territories
- `--locales STATES` = 50 states + DC only
- `--locales TERRITORIES` = 5 territories only
- `--locales CA,TX,NY` = specific states

---

## Workflow 2: Creating Missing Assessments from Notion

### When to Use
- Product requirements documented in Notion assessments database
- Some assessments not yet created in Admin Portal
- Need to ensure Admin Portal configuration matches Notion documentation

### Prerequisites
- Notion assessments database with all required assessments documented
- `product-configuration-cli` configured with appropriate profile
- Product ID for the target product

### Steps

#### 1. Get Assessment Lists from Both Sources

**From Notion:**
```bash
# Query Notion MCP to get all assessment names
# Filter out "List" data types (not supported by CLI)
# Result: 85 assessments (for BOP example)
```

**From Admin Portal:**
```bash
product-configuration-cli -p nest-sandbox assessments list $PRODUCT_ID --json | \
  jq -r '.data.items[] | .name' | sort > /tmp/admin_assessments.txt

wc -l /tmp/admin_assessments.txt
# Result: 71 assessments (for BOP example)
```

#### 2. Compare and Find Missing Assessments

```bash
# Create sorted list from Notion (excluding List types)
cat > /tmp/notion_assessments.txt << 'EOF'
Abuse/Molestation Exclusion
BCEG Grade
... (all assessment names from Notion)
EOF

# Find assessments in Notion but not in Admin Portal
comm -23 <(sort /tmp/notion_assessments.txt) /tmp/admin_assessments.txt
```

**Example Output:**
```
Building Description
Building Owner Address line 1
Building Owner Name
Loss Payee Name
...
```

#### 3. Get Full Details for Missing Assessments

Query Notion for the missing assessments to get:
- Data Type (String, Integer, Boolean, etc.)
- Target (party, policy, insurable_object)
- Default Value (if any)

```sql
-- Example Notion query
SELECT
  "Assessment Name",
  "Data Type",
  "What is this assessment evaluating?",
  "Default Value"
FROM assessments_db
WHERE "Assessment Name" IN (
  'Building Description',
  'Building Owner Name',
  ...
)
ORDER BY "Assessment Name"
```

#### 4. Create Missing Assessments in Batch

**For String Assessments (most common):**
```bash
#!/bin/bash
PRODUCT_ID="82da0bcd-390e-45f7-ba7e-11b250f71806"
PROFILE="nest-sandbox"

# String assessments to create (all policy-level in this example)
assessments=(
  "Building Description"
  "Building Owner Address line 1"
  "Building Owner Name"
  "Loss Payee Name"
  "Loss Payee Address line 1"
  "Equipment Description"
)

for name in "${assessments[@]}"; do
  echo "Creating: $name"
  product-configuration-cli -p $PROFILE assessments create $PRODUCT_ID \
    --name "$name" \
    --target policy \
    --data-type STR \
    --locales ALL
  echo "---"
done

echo ""
echo "Summary: Created ${#assessments[@]} string assessments"
```

**For Other Data Types:**
Adjust `--data-type` and `--target` based on Notion data:
- Integer counts: `--data-type INT --target insurable_object`
- Boolean flags: `--data-type BOOL --target party`

#### 5. Verify Completeness

```bash
# Count assessments in Admin Portal after creation
product-configuration-cli -p nest-sandbox assessments list $PRODUCT_ID --json | \
  jq '.data.items | length'

# Should match: (Notion count - List type count)
# Example: 88 Notion assessments - 3 List types = 85 expected in Admin Portal
```

### Handling Special Cases

**List Data Type:**
- Not supported by `product-configuration-cli`
- Options:
  1. Skip for now (document as limitation)
  2. Create as `STR` type if it's really just a string field
  3. Handle through UI or API directly

**Assessments in Admin Portal but Not in Notion:**
- May indicate undocumented requirements
- Add to Notion for completeness
- Verify with product owner if they're still needed

### Example: Complete BOP Assessment Sync

**Initial State:**
- Notion: 88 assessments (85 non-List)
- Admin Portal: 71 assessments
- Gap: 14 assessments missing

**Actions Taken:**
1. Identified 19 missing assessments (including 3 List types)
2. Skipped 3 List type assessments
3. Created 16 string assessments in batch
4. Verified final count: 87 assessments in Admin Portal (85 expected + 2 extra)

**Final State:**
- All non-List assessments from Notion now exist in Admin Portal
- Ready for default value configuration (Workflow 1)

---

## Integration with Agentic Product Definition

### When Creating Products from Filings

After generating the product configuration JSON and applying coverages via CLI, you may need to:

1. **Create missing assessments** that were referenced in the configuration but don't exist yet
2. **Set default values** for assessments based on filing documentation or ROC defaults
3. **Verify completeness** by comparing to Notion requirements database

### Recommended Order

1. Create product, underwriters, coverages (existing workflow)
2. **Create assessments** with correct targets and data types (Workflow 2)
3. **Set assessment defaults** based on inventory or filing rules (Workflow 1)
4. Create plans and offerings
5. Activate locales

### Assessment Sources in Filings

Filings may specify assessments through:
- **Required information sections** → Assessments that must be collected
- **Underwriting questions** → Boolean/selection assessments
- **Rating variable definitions** → Attributes needed for rating (may need assessments)
- **Eligibility criteria** → Boolean assessments for qualification

Not all ROC attributes require assessments. Many are derived through enrichment steps.

---

## Troubleshooting

### Assessment Not Found During Delete
```
Error: Assessment "xyz" not found
```
- May have already been deleted or never existed
- Check exact spelling (case-sensitive)
- Use `list` command to see current assessments

### Invalid Data Type
```
Error: Invalid data type "LIST"
```
- CLI only supports: STR, INT, DEC, BOOL, DT
- Use STR as fallback or handle through UI

### Locale Configuration Issues
```
Error: Invalid locale code
```
- Use `ALL`, `STATES`, `TERRITORIES`, or valid 2-letter codes
- Check for typos in comma-separated list

### Target Mismatch
```
Error: Invalid target "Policy"
```
- Target must be lowercase: `party`, `policy`, or `insurable_object`
- Check Notion "What is this assessment evaluating?" field for correct target

---

## Best Practices

1. **Always work in order:** Create product → Create assessments → Set defaults → Create plans
2. **Document mappings:** Keep comparison documents showing Notion ↔ Inventory ↔ Admin Portal
3. **Verify after batch operations:** Spot-check a few assessments to confirm defaults applied correctly
4. **Use version control:** Track assessment changes in Notion with dates/versions
5. **Coordinate with engineering:** Some assessments may need form field mapping or backend support
6. **Test in sandbox first:** Always validate workflow in sandbox before running in production

---

## CLI Reference

### List Assessments
```bash
product-configuration-cli -p <profile> assessments list <productId> [--json]
```

### Get Single Assessment
```bash
product-configuration-cli -p <profile> assessments get <productId> <assessmentName> [--json]
```

### Create Assessment
```bash
product-configuration-cli -p <profile> assessments create <productId> \
  --name "<name>" \
  --target <party|policy|insurable_object> \
  --data-type <STR|INT|DEC|BOOL|DT> \
  [--default-value "<value>"] \
  [--locales <ALL|STATES|TERRITORIES|CA,TX,...>] \
  [--party-types <PERSON,ORGANIZATION>] \
  [--insurable-object-types <AUTOMOBILE,VEHICLE,...>]
```

### Delete Assessment
```bash
product-configuration-cli -p <profile> assessments delete <productId> <assessmentName>
```

**Note:** There is no update command. To change an assessment, delete and recreate it.
