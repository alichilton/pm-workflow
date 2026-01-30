# PM Copilot Setup Guide

A step-by-step guide to get PM Copilot running in Cursor with Claude Code on a fresh Mac.

---

## Before You Start

**What you need:**
- macOS
- A GitHub account with access to the PM Workflow repository
- A Sure Platform Shortcut account
- Access to the Grapefruit Notion workspace

**What the setup script will install:**
- Homebrew (Mac package manager)
- Node.js (required for MCP servers)
- GitHub CLI (for cloning private repos)
- Cursor (AI-powered code editor)
- Claude Code CLI
- MCP integrations (Notion, Shortcut, Stork)

---

## Quick Start

### Step 1: Download the project

1. Go to [github.com/sureapp/PM-Workflow](https://github.com/sureapp/PM-Workflow)
2. Click the green **Code** button
3. Click **Download ZIP**
4. Open your Downloads folder and double-click the ZIP to unzip it
5. Rename the folder from `PM-Workflow-main` to `PM Workflow`
6. Move the folder to your Documents

![Download ZIP](screenshots/setup/github-download-zip.png)

### Step 2: Run the setup script

Open Terminal (`Cmd + Space`, type "Terminal", press Enter) and run:

```bash
cd ~/Documents/PM\ Workflow
./setup.sh
```

**Tip:** If you put the folder somewhere else, type `cd ` (with a space), then drag the folder from Finder into Terminal to get the correct path.

That's it! The script installs everything automatically:
- Homebrew (Mac package manager)
- Node.js
- GitHub CLI
- Cursor
- Claude Code CLI
- MCP configuration

Just follow the prompts and answer `y` to each step.

![Setup Script](screenshots/setup/setup-script-output.png)

---

## What the Script Does

| Step | What happens |
|------|--------------|
| **Homebrew** | Installs if missing, adds to PATH |
| **Node.js** | `brew install node` |
| **GitHub CLI** | `brew install gh`, then `gh auth login` |
| **Cursor** | Opens cursor.com for download |
| **Claude CLI** | `brew install anthropic/claude-code/claude` |
| **MCP config** | Creates config with 4 MCP servers |
| **Claude auth** | Opens browser for Anthropic login |

---

## MCP Servers

The config includes 4 MCP servers that give Claude superpowers:

| Server | What it does | Setup needed |
|--------|--------------|--------------|
| **Notion** | Publish briefs, query databases | OAuth (browser login on first use) |
| **Shortcut** | Your stories, sprint data | API token |
| **Canary** | Design system components | None for MCP; GitHub token for prototypes |
| **Stork** | Partner requirements | API token |

---

## API Tokens

When prompted, the script opens the Shortcut token page and config file together.

**Shortcut token:**
1. Generate a token at the page that opens
2. Copy it
3. Paste in config file (replace `YOUR_SHORTCUT_TOKEN_HERE`)

**Stork token:**
- Get from your admin or #pm-copilot Slack
- Paste in config file (replace `YOUR_STORK_TOKEN_HERE`)

**Canary:** No token needed for MCP. See below for prototype setup.

**Notion:** No token needed - authenticates via browser on first use.

Save the file (`Cmd + S`)

---

## Prototype Setup (Canary Components)

The setup script includes an optional step to configure Canary prototypes. If you skipped it or need to set it up manually, follow these steps.

Canary prototypes use `@sureapp/canary-design-system` from GitHub Packages, which requires a GitHub token with `read:packages` scope.

### Get a GitHub Token

1. Go to [github.com/settings/tokens](https://github.com/settings/tokens)
2. Click **Generate new token (classic)**
3. Give it a name like "npm packages"
4. Select the `read:packages` scope
5. Click **Generate token**
6. Copy the token

### Configure npm

In the prototypes folder, copy the example file and add your token:

```bash
cd ~/Documents/PM\ Workflow/prototypes/surecraft-prototypes
cp .npmrc.example .npmrc
```

Edit `.npmrc` and replace `YOUR_GITHUB_TOKEN_HERE` with your token:

```
@sureapp:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=ghp_your_token_here
```

Then install dependencies:

```bash
npm install
```

---

### Step 6: Install Claude Code Extension in Cursor

1. Open **Cursor** (from Applications)
2. Press `Cmd + Shift + X` to open Extensions
3. Search for **"Claude Code"**
4. Click **Install**

![Claude Code Extension](screenshots/setup/claude-extension-install.png)

---

### Step 7: Open the Project in Cursor

1. In Cursor: **File > Open Folder**
2. Navigate to `Documents` and select `PM Workflow`
3. Click **Open**

---

### Step 8: Set Up Your Profile (/onboard)

1. Click the **Claude icon** in the left sidebar
2. Type `/onboard` and press Enter
3. Answer the questions:
   - **Name**: Your first name
   - **Role**: PM, TPM, Designer, etc.
   - **Pod**: Phoenix, Kiwi, Mango, Dolphin, Raven, or Finansure
   - **Shortcut username**: Your @mention name (e.g., `@jnguyen`)
   - **Domains**: Areas you work in (CDF, Policy, Rater, etc.)

![Onboard Command](screenshots/setup/onboard-command.png)

---

### Step 9: Verify Everything Works (/today)

1. In Claude Code, type `/today`
2. Press Enter

**What you should see:**
- Your Shortcut stories (grouped by status)
- Grapefruit projects in progress
- Recent feature request activity
- Suggested priorities for the day

The first time, Notion may prompt you to authorize access. Follow the browser prompts.

![Today Command](screenshots/setup/today-command.png)

---

## Troubleshooting

### Homebrew command not found

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
```

### GitHub authentication failed

```bash
gh auth status    # Check status
gh auth login     # Re-authenticate
```

### MCP server not connected

1. Check config exists:
   ```bash
   cat ~/Library/Application\ Support/Claude/claude_desktop_config.json
   ```
2. Verify JSON is valid (no missing commas)
3. Restart Cursor (`Cmd + Q`, then reopen)

### Shortcut stories not appearing

- Verify your API token is correct in the config file
- Check your Shortcut username matches exactly (including `@`)

### npx commands failing

```bash
node --version    # Should show a version
brew install node # Install if missing
```

### Need more help?

- Ask in **#pm-copilot** Slack channel
- Check `README.md` for additional docs

---

## Quick Reference

### Commands

| Command | What it does |
|---------|--------------|
| `/onboard` | Set up or update your profile |
| `/today` | Daily standup across all tools |
| `/help` | See available commands |

### Key File Locations

| File | Location |
|------|----------|
| MCP config | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| User profile | `.claude/user-profile.json` |
| Approved briefs | `briefs/` folder |

### What You Can Do

Once set up, describe what you need in natural language:

- **"Help me write a brief for [feature idea]"**
- **"Publish the brief to Notion"**
- **"Analyze feature requests"**
- **"Create a prototype for [scenario]"**

---

## Next Steps

1. **Try `/today`** each morning for your personalized standup
2. **Start a brief** by describing a feature idea to Claude
3. **Explore the skills** - Claude automatically uses the right tools

Welcome to PM Copilot!
