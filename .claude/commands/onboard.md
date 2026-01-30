# PM Copilot Onboarding

Welcome the user to PM Copilot and collect their profile information.

## Workflow

1. **Welcome message**: Brief intro to what PM Copilot does

2. **Collect information** (ask one at a time):
   - **Name**: "What's your name?"
   - **Role**: "What's your role?" (PM, TPM, Designer, Engineering Lead, etc.)
   - **Pod**: "Which pod are you on?" (Phoenix, Kiwi, Mango, Dolphin, Raven, Finansure)
   - **Shortcut username**: "What's your Shortcut mention name? (e.g., @jnguyen)"
   - **Domains**: "Which domains do you primarily work in?" (Policy, Rater, CDF, Documents, Connect, Offering, Product Definition, CRM, Emails, Locales, Company, Reporting)

3. **Save profile**: Write the collected info to `.claude/user-profile.json`

4. **Confirm**: Show a summary of what was saved and explain how this info will be used:
   - Name: Personalization
   - Role: Adjusts detail level in responses
   - Pod: Filters relevant projects and iterations
   - Shortcut username: Powers `/today` to find your stories
   - Domains: Filters feature requests to what's relevant to you

5. **Next steps**: Suggest they try `/today` to see their personalized standup

## Profile File Format

Save to `.claude/user-profile.json`:

```json
{
  "name": "Jason",
  "role": "PM",
  "pod": "Phoenix",
  "shortcut_username": "@jnguyen",
  "domains": ["CDF", "Policy"],
  "onboarded_at": "2026-01-24"
}
```

## Notes

- Be conversational and welcoming
- If they've already onboarded (profile exists), offer to update their info
- The profile file is gitignored (personal info)
