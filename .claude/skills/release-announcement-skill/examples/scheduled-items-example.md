# Scheduled Items Release Announcement Example

This example shows a complete release announcement for the Scheduled Items feature.

**Context:** First feature enabling Business Owners Policies (BOP) with multiple insurable objects per coverage.

**Key Elements:**
- Problem: Can't configure scheduled items in UI
- Solution: Apply coverages to specific insurable objects
- Impact: Enables Accelerant BOP and future commercial lines
- Specific examples with dollar amounts

---

## 🏢 Internal Slack Announcement

The Raven Pod is excited to announce that we released **Scheduled Items** support in the Admin Portal UI! This work directly enables us to support **Accelerant's BOP product** and future commercial insurance offerings.

### **The Problem We Solved**

Product Set Up did not support configuring Scheduled Items in the UI. This created a critical gap in our ability to configure and sell Business Owners Policies (BOP) and other commercial lines where coverage extends across multiple premises, equipment, or other insurable objects.

Without this capability, we couldn't:
- Capture schedules of locations or equipment with their own attributes (address, building details, equipment type, limits, deductibles)
- Associate specific coverages with individual insurable objects (e.g., Personal Property coverage applied to electronic equipment with a 10k limit)
- Support products requiring blanket limits across multiple scheduled items

### The Outcome

The product set up UI now supports applying coverages and assessments to **specific insurable objects** on a Line of Business. This is a fundamental requirement for BOP and any product requiring item-by-item coverage configuration.

### **Capabilities**

Non-technical users can now:
- **Apply coverages to specific insurable objects** (vs. full policy only)
  - Example: Personal Property coverage applied to a specific piece of equipment with its own $10k limit
- **Set defaults for coverage limits and assessments** per insurable object
  - Example: Electronic Equipment gets default $50k limit, Camera Equipment gets default $15k limit
- **Support multiple insurable objects** on a single Line of Business
  - Example: Mac workstations, camera kits, and printers each with their own values and deductibles

### Why This Matters

This enhancement closes a critical functionality gap needed to support **Accelerant** and future BOP products. It marks Product Configuration's expansion into commercial lines and multi-object coverage structures.

What previously required custom backend development for each partner now takes minutes through the UI, enabling PDT to independently configure complex commercial products.

**Partner Enablement:**
- **Accelerant**: Table stakes requirement for BOP launch
- **Future Auto products**: Multi-vehicle coverage support

### Demo Video

*(Demo video to be added)*

---

## More Details for those interested

▶ ### 💻 Technical Summary

**Backend Implementation:**
- Support for multiple insurable objects per Line of Business
- Coverage limits and assessments can be assigned to specific insurable objects
- Defaults are set at the insurable object level

**UI Implementation:**
- New toggle when creating coverages: "Applies to insurable objects" vs "Applies to full policy"
- Dropdown selection for insurable objects (similar to homeowners fields pattern)
- Configuration interface for setting defaults per insurable object

**Scope:**
- ✅ UI toggle for coverage application scope (insurable objects vs full policy)
- ✅ Backend support for multiple insurable objects on LOB
- ✅ Assignment of coverage limits/assessments to insurable objects as defaults
- ✅ UI for assigning coverage limits/assessments to insurable objects

▶ ### 🗣️ Partner Facing Announcement

> *If a partner needs to be informed of this release note and/or wants to understand functionality better, this section can be used to provide an answer to the partners question and/or request for more information.*

**Enhancement:** Scheduled Items support for applying coverages to multiple insurable objects

**When:** January 2026

**What Changed:**
Product Set Up now supports configuring coverages that apply to specific insurable objects (locations, equipment, vehicles) rather than only policy-wide coverages. This enables products like Business Owners Policies where different items need individual coverage limits and deductibles.

**How It Works:**
When setting up a product, you can now:
1. Specify that a coverage applies to specific insurable objects
2. Configure which insurable objects are available for that coverage
3. Set default limits and deductibles for each insurable object type

**Example Use Cases:**
- BOP with multiple business locations, each with its own property coverage limit
- Commercial property with scheduled equipment (cameras, computers, machinery) each with individual limits
- Auto products with multiple vehicles under one policy

@raven-pod ++

---

## Notes on This Example

**Effective elements:**
- Specific examples with dollar amounts ($10k, $50k)
- Clear before/after contrast (custom backend → minutes in UI)
- Real partner name (Accelerant) with specific context (BOP requirement)
- Concrete capability descriptions with parenthetical alternatives
- Three-level specificity: feature → capability → example

**Pattern to follow:**
- Problem statement shows what was impossible
- Outcome shows the core capability added
- Capabilities show specific actions users can take
- Impact shows business value and partner enablement
