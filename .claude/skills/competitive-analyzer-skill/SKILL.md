# Competitive Analyzer Skill

## Overview
Surfaces competitive intelligence and market signals relevant to Sure Platform's Grapefruit division. Can be invoked directly or runs as part of the `/today` daily standup.

## Activation
- Direct: "What's happening with competitors?" or "Competitive analysis"
- Automatic: Invoked by `/today` command

## Intelligence Categories

### 1. Insurtech Competitors
Policy administration and insurtech platform competitors:
- **Guidewire** - guidewire.com/blog, press releases
- **Duck Creek** - duckcreek.com/resources, news
- **Majesco** - majesco.com/news
- **Socotra** - socotra.com/blog
- **Insurity** - insurity.com/news

Track: Product launches, feature announcements, partnership wins, funding rounds

### 2. Industry News
Insurance technology and market trends:
- **Insurance Journal** - insurancejournal.com
- **Coverager** - coverager.com
- **InsurTech News** - insurtechnews.com
- **Digital Insurance** - dig-in.com

Track: Market trends, regulatory changes, technology adoption patterns

### 3. Partner & Market Signals
News about current and prospective partners:
- **Canopy** - canopyconnect.com
- **Jewelers Mutual** - jewelersmutual.com
- **AmTrust** - amtrustfinancial.com
- **Chubb** - chubb.com
- **Mutual of Omaha** - mutualofomaha.com
- **Toyota Insurance** - toyotainsurance.com

Track: Product launches, distribution partnerships, technology investments, leadership changes

## Output Format

When invoked, produce a concise digest:

```markdown
## Competitive Intel

### Competitor Activity
- [Competitor]: [What happened] - [Why it matters to Sure]

### Industry Trends
- [Trend]: [Summary] - [Relevance to Grapefruit roadmap]

### Partner Signals
- [Partner]: [News] - [Potential impact on relationship]

### Key Takeaway
[One sentence on most actionable insight]
```

## Behavior Guidelines

1. **Recency matters**: Prioritize news from last 7 days
2. **Relevance filter**: Only surface items that could impact Sure's roadmap or partner relationships
3. **Actionable framing**: Always include "why it matters" context
4. **Brevity**: This is a digest, not a report. 3-5 bullets per category max
5. **No fluff**: Skip generic industry news that doesn't inform decisions

## Web Search Queries

When gathering intel, use targeted searches:
- `"[Competitor] insurance platform" news 2026`
- `"[Partner]" insurtech OR "insurance technology" 2026`
- `policy administration system news 2026`
- `insurtech funding announcement 2026`

## Integration with /today

When called from `/today`, output should be condensed to fit the daily standup format:
- Max 5 total items across all categories
- Lead with most actionable item
- Link to sources for follow-up reading
