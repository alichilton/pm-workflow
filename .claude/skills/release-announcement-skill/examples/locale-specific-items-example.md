# Locale-Specific Coverage Items Example

This example demonstrates a release announcement with strong metrics and performance data.

**Context:** Feature enabling per-state configuration with significant performance improvements.

**Key Elements:**
- Quantified efficiency gains ("4 hours to minutes")
- Performance metrics ("90.2% improvement")
- Multiple benefit categories (efficiency, control, errors, scalability)
- Visual data (chart showing performance improvement)

---

## 🇺🇸 Internal Slack Announcement

### 🎉 The Raven Pod officially launched Locale-Specific Coverage Items & Defaults in the Admin Portal UI! 🚀

### What problem are we solving?

Previously, Product Set Up did not support setting locale-specific coverage levels, coinsurance, and deductibles in the UI. It also did not support setting default values for those items to display in purchase flows. Products (Chubb AD&D and AmTrust) requiring different coverage items per locale and defaults needed **manual backend intervention for every change** – creating bottlenecks, delays, and frequent configuration errors.

### 🌟 Outcomes:

The new** Locale-Specific Coverage Items & Defaults UI** enhances our ability to support partner requirements and ensures a more scalable and efficient configuration experience.

- **Efficiency Gains**: What previously required hours of engineering time and back-and-forth communication now takes minutes through the UI.
- **Enhanced Product Configuration Control**: PDT can now independently configure these values through the Admin Portal UI, reducing the need for manual backend intervention
- **Error Reduction**: Eliminated the "defaults headache" by providing complete visibility into product defaults across all locales
- **Scalability Breakthrough**: Products with many locales now load and operate with 90.2% better performance

### ✨ New Admin Portal UI Capabilities:

- Locale-specific **coverage levels** (e.g., $100,000 maximum per claim amount for NY, $10,000 maximum per claim amount for CA)
- Locale-specific **deductibles** (e.g., $0 deductible in NY, $10 deductible in CA)
  - Example req: Accident Medical Expense
    - $0 Deductible
      - No deductible in CA
- Locale-specific **coinsurance** (e.g., 0% coinsurance in NY, 10% coinsurance in CA)
- Locale-specific **default values** for all the items above
  - Personal Property Coverage
    - $5,000 (default)
    - $10,000
    - $15,000
    - $20,000
    - $25,000
    - $30,000
    - $35,000
    - $40,000
    - $45,000

### Business Impact at a Glance

- Configuration time slashed from **4 hours** to just **minutes**
- Eliminated costly manual backend interventions
- Drastically reduced configuration errors and related support tickets
- And led to a **90.2% performance improvement** across the system as outlined in the bar chart below

[Performance chart showing improvement]

### Demo

[Demo video]

---

## Notes on This Example

**Effective elements:**
- **Hard metrics**: "4 hours to minutes", "90.2% performance improvement"
- **Four-part outcome structure**: Efficiency, Control, Errors, Scalability
- **Nested examples**: Shows hierarchy of configuration (coverage → values → states)
- **Visual data**: Chart reinforcing the performance claim
- **Before/after emphasis**: Manual backend intervention → self-service UI

**When to use this pattern:**
- Feature with measurable performance improvements
- Significant efficiency gains that can be quantified
- Multiple categories of benefits (not just one type of impact)
- Engineering has provided concrete metrics

**Pattern to follow:**
- Lead with outcomes (not capabilities)
- Group benefits by category
- Use specific numbers when available
- Include visual proof if data exists
