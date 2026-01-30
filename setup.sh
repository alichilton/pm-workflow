#!/bin/bash

# PM Copilot Setup Script
# Run this once to set up your environment from scratch
#
# Quick start:
#   1. Download ZIP from https://github.com/sureapp/PM-Workflow
#   2. Unzip, rename to "PM Workflow", move to Documents
#   3. Open Terminal and run: cd ~/Documents/PM\ Workflow && ./setup.sh

set -e

echo "================================================"
echo "  PM Copilot Setup"
echo "================================================"
echo ""
echo "This script will install and configure everything"
echo "you need to run PM Copilot on a fresh Mac."
echo ""

# ================================================
# Part 1: Prerequisites
# ================================================

echo "================================================"
echo "  Part 1: Installing Prerequisites"
echo "================================================"
echo ""

# --- Homebrew ---
if command -v brew &> /dev/null; then
    echo "[OK] Homebrew is installed"
else
    echo "[!] Homebrew not found. Installing..."
    echo ""
    echo "    You may be prompted for your Mac password."
    echo ""
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for this session
    if [[ -f /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"

        # Add to shell profile for future sessions
        SHELL_PROFILE=""
        if [[ -f "$HOME/.zprofile" ]]; then
            SHELL_PROFILE="$HOME/.zprofile"
        elif [[ -f "$HOME/.bash_profile" ]]; then
            SHELL_PROFILE="$HOME/.bash_profile"
        else
            SHELL_PROFILE="$HOME/.zprofile"
        fi

        if ! grep -q 'brew shellenv' "$SHELL_PROFILE" 2>/dev/null; then
            echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$SHELL_PROFILE"
            echo "    Added Homebrew to $SHELL_PROFILE"
        fi
    fi

    echo "[OK] Homebrew installed"
fi

echo ""

# --- Node.js ---
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "[OK] Node.js is installed ($NODE_VERSION)"
else
    echo "[!] Node.js not found. Installing..."
    brew install node
    echo "[OK] Node.js installed ($(node --version))"
fi

echo ""

# --- Git ---
if command -v git &> /dev/null; then
    echo "[OK] Git is installed"
else
    echo "[!] Git not found. Installing..."
    brew install git
    echo "[OK] Git installed"
fi

echo ""

# --- GitHub CLI ---
if command -v gh &> /dev/null; then
    echo "[OK] GitHub CLI is installed"
else
    echo "[!] GitHub CLI not found. Installing..."
    brew install gh
    echo "[OK] GitHub CLI installed"
fi

# Check GitHub authentication
echo ""
if gh auth status &> /dev/null; then
    echo "[OK] GitHub CLI is authenticated"
else
    echo "[!] GitHub CLI is not authenticated"
    echo ""
    read -p "Authenticate with GitHub now? (y/n) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo ""
        echo "Follow the prompts to authenticate:"
        echo "  1. Select 'GitHub.com'"
        echo "  2. Select 'HTTPS'"
        echo "  3. Select 'Yes' to authenticate Git"
        echo "  4. Select 'Login with a web browser'"
        echo "  5. Copy the code and paste it in the browser"
        echo ""
        gh auth login
        echo "[OK] GitHub CLI authenticated"
    else
        echo "[SKIP] You'll need to run 'gh auth login' later to clone private repos"
    fi
fi

echo ""

# --- Cursor ---
if [[ -d "/Applications/Cursor.app" ]]; then
    echo "[OK] Cursor is installed"
else
    echo "[!] Cursor not found in Applications"
    echo ""
    echo "    Cursor is a code editor where you'll use PM Copilot."
    echo ""
    read -p "Open cursor.com to download? (y/n) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        open "https://cursor.com"
        echo ""
        echo "    1. Download Cursor from the website"
        echo "    2. Drag it to your Applications folder"
        echo "    3. Open Cursor and complete the setup wizard"
        echo ""
        read -p "Press Enter when Cursor is installed..." -r

        if [[ -d "/Applications/Cursor.app" ]]; then
            echo "[OK] Cursor is installed"
        else
            echo "[WARN] Cursor not detected. Continuing anyway..."
        fi
    else
        echo "[SKIP] Install Cursor from cursor.com before using PM Copilot"
    fi
fi

echo ""

# ================================================
# Part 2: Clone Repository (if needed)
# ================================================

# Check if we're in the PM Workflow directory or need to clone
PM_WORKFLOW_DIR="$HOME/Documents/PM Workflow"
REPO_URL="sureapp/PM-Workflow"

# Check if we're already in the repo
if [[ -f "./CLAUDE.md" ]] && [[ -f "./mcp-config.sample.json" ]]; then
    echo "[OK] Already in PM Workflow directory"
    PM_WORKFLOW_DIR="$(pwd)"
elif [[ -d "$PM_WORKFLOW_DIR" ]] && [[ -f "$PM_WORKFLOW_DIR/CLAUDE.md" ]]; then
    echo "[OK] PM Workflow already cloned at $PM_WORKFLOW_DIR"
else
    echo "================================================"
    echo "  Part 2: Clone Repository"
    echo "================================================"
    echo ""

    if gh auth status &> /dev/null; then
        echo "Cloning PM Workflow repository..."
        mkdir -p "$HOME/Documents"
        cd "$HOME/Documents"

        if gh repo clone "$REPO_URL" "PM Workflow" 2>/dev/null; then
            echo "[OK] Repository cloned to $PM_WORKFLOW_DIR"
        else
            echo "[ERROR] Failed to clone repository."
            echo "        Make sure you have access to $REPO_URL"
            echo "        Try: gh auth login"
            exit 1
        fi
    else
        echo "[ERROR] GitHub CLI not authenticated. Cannot clone repository."
        echo "        Run: gh auth login"
        exit 1
    fi
fi

# Change to the PM Workflow directory
cd "$PM_WORKFLOW_DIR"

echo ""

# ================================================
# Part 3: Claude Code Setup
# ================================================

echo "================================================"
echo "  Part 3: Claude Code Setup"
echo "================================================"
echo ""

# --- Claude Code CLI ---
if command -v claude &> /dev/null; then
    echo "[OK] Claude Code CLI is installed"
else
    echo "[!] Claude Code CLI not found. Installing..."

    if command -v brew &> /dev/null; then
        brew install anthropic/claude-code/claude
    else
        npm install -g @anthropic-ai/claude-code
    fi

    echo "[OK] Claude Code CLI installed"
fi

echo ""

# --- Project Folders ---
echo "Creating project folders..."

mkdir -p briefs prototypes product-marketing

touch briefs/.gitkeep 2>/dev/null || true
touch prototypes/.gitkeep 2>/dev/null || true
touch product-marketing/.gitkeep 2>/dev/null || true

echo "[OK] Folders created (briefs/, prototypes/, product-marketing/)"

echo ""

# ================================================
# Part 4: MCP Configuration
# ================================================

echo "================================================"
echo "  Part 4: MCP Configuration"
echo "================================================"
echo ""

MCP_CONFIG_DIR="$HOME/Library/Application Support/Claude"
MCP_CONFIG_FILE="$MCP_CONFIG_DIR/claude_desktop_config.json"
SAMPLE_CONFIG="$PM_WORKFLOW_DIR/mcp-config.sample.json"

if [ -f "$MCP_CONFIG_FILE" ]; then
    echo "[OK] MCP config already exists at:"
    echo "     $MCP_CONFIG_FILE"
    echo ""
    echo "    To add PM Copilot integrations, merge the contents of"
    echo "    mcp-config.sample.json into your existing config."
else
    if [ -f "$SAMPLE_CONFIG" ]; then
        echo "No MCP config found."
        echo ""
        read -p "Create MCP config from sample? (y/n) " -n 1 -r
        echo ""

        if [[ $REPLY =~ ^[Yy]$ ]]; then
            mkdir -p "$MCP_CONFIG_DIR"
            cp "$SAMPLE_CONFIG" "$MCP_CONFIG_FILE"
            echo "[OK] MCP config created"
            echo ""
            echo "================================================"
            echo "  ACTION REQUIRED: Add Your API Tokens"
            echo "================================================"
            echo ""
            echo "You need to add two API tokens to the config file:"
            echo ""
            echo "1. SHORTCUT_API_TOKEN:"
            echo "   → Go to: https://app.shortcut.com/settings/account/api-tokens"
            echo "   → Click 'Generate Token'"
            echo "   → Copy the token"
            echo ""
            echo "2. STORK_API_TOKEN:"
            echo "   → Ask your admin or check #pm-copilot Slack"
            echo ""
            read -p "Open config file now to add tokens? (y/n) " -n 1 -r
            echo ""

            if [[ $REPLY =~ ^[Yy]$ ]]; then
                # Also open the Shortcut token page
                open "https://app.shortcut.com/settings/account/api-tokens"
                sleep 1
                open "$MCP_CONFIG_FILE"
                echo ""
                echo "    1. The Shortcut token page is open in your browser"
                echo "    2. Generate a token and copy it"
                echo "    3. Paste it in the config file (replace YOUR_SHORTCUT_TOKEN_HERE)"
                echo "    4. Add your Stork token too (replace YOUR_STORK_TOKEN_HERE)"
                echo "    5. Save the file (Cmd + S)"
                echo ""
                read -p "Press Enter when you've added your tokens..." -r
            fi
        fi
    else
        echo "[WARN] mcp-config.sample.json not found. Skipping MCP setup."
        echo "       You'll need to configure MCP manually."
    fi
fi

echo ""

# ================================================
# Part 5: Authentication
# ================================================

echo "================================================"
echo "  Part 5: Claude Code Authentication"
echo "================================================"
echo ""

# Check if already authenticated
if claude auth status &> /dev/null 2>&1; then
    echo "[OK] Claude Code is already authenticated"
else
    read -p "Authenticate Claude Code now? (y/n) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo ""
        echo "A browser window will open. Sign in with your Anthropic account."
        echo ""
        claude auth login
        echo "[OK] Claude Code authenticated"
    else
        echo "[SKIP] Run 'claude auth login' later to authenticate"
    fi
fi

echo ""

# ================================================
# Part 6: Prototype Setup (Canary Components)
# ================================================

echo "================================================"
echo "  Part 6: Prototype Setup (Canary Components)"
echo "================================================"
echo ""

PROTOTYPE_DIR="$PM_WORKFLOW_DIR/prototypes/surecraft-prototypes"
NPMRC_FILE="$PROTOTYPE_DIR/.npmrc"
NPMRC_EXAMPLE="$PROTOTYPE_DIR/.npmrc.example"

echo "Canary prototypes use @sureapp/canary-design-system from GitHub Packages."
echo "This requires a GitHub token with 'read:packages' scope."
echo ""

if [ -f "$NPMRC_FILE" ]; then
    # Check if token is already configured (not the placeholder)
    if grep -q "YOUR_GITHUB_TOKEN_HERE" "$NPMRC_FILE" 2>/dev/null; then
        echo "[!] .npmrc exists but has placeholder token"
        NEEDS_TOKEN=true
    else
        echo "[OK] Prototype npm config already configured"
        NEEDS_TOKEN=false
    fi
else
    NEEDS_TOKEN=true
fi

if [ "$NEEDS_TOKEN" = true ]; then
    read -p "Set up GitHub token for Canary components? (y/n) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo ""
        echo "================================================"
        echo "  Creating GitHub Token"
        echo "================================================"
        echo ""
        echo "1. A browser will open to GitHub token settings"
        echo "2. Click 'Generate new token (classic)'"
        echo "3. Name it 'npm packages' or similar"
        echo "4. Select ONLY the 'read:packages' scope"
        echo "5. Click 'Generate token'"
        echo "6. Copy the token (starts with 'ghp_')"
        echo ""
        read -p "Press Enter to open GitHub token page..." -r
        open "https://github.com/settings/tokens"
        echo ""
        echo "After creating and copying your token, paste it below."
        echo "(The token will not be displayed as you type)"
        echo ""
        read -s -p "Enter your GitHub token: " GITHUB_TOKEN
        echo ""

        if [ -n "$GITHUB_TOKEN" ]; then
            # Create .npmrc with the token
            if [ -f "$NPMRC_EXAMPLE" ]; then
                sed "s/YOUR_GITHUB_TOKEN_HERE/$GITHUB_TOKEN/" "$NPMRC_EXAMPLE" > "$NPMRC_FILE"
            else
                # Create from scratch if example doesn't exist
                cat > "$NPMRC_FILE" << EOF
@sureapp:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=$GITHUB_TOKEN
EOF
            fi
            echo ""
            echo "[OK] .npmrc created with your GitHub token"
            echo ""

            # Offer to install dependencies
            read -p "Install prototype dependencies now? (y/n) " -n 1 -r
            echo ""

            if [[ $REPLY =~ ^[Yy]$ ]]; then
                echo ""
                echo "Installing dependencies..."
                cd "$PROTOTYPE_DIR"
                if npm install; then
                    echo ""
                    echo "[OK] Prototype dependencies installed"
                else
                    echo ""
                    echo "[WARN] npm install failed. Check your token has 'read:packages' scope."
                fi
                cd "$PM_WORKFLOW_DIR"
            else
                echo "[SKIP] Run 'npm install' in prototypes/surecraft-prototypes later"
            fi
        else
            echo "[SKIP] No token entered. You can set this up later."
            echo "       See: prototypes/surecraft-prototypes/.npmrc.example"
        fi
    else
        echo "[SKIP] Prototype setup skipped. To set up later:"
        echo "       1. Create a GitHub token at github.com/settings/tokens"
        echo "       2. Copy .npmrc.example to .npmrc in prototypes/surecraft-prototypes"
        echo "       3. Replace YOUR_GITHUB_TOKEN_HERE with your token"
        echo "       4. Run 'npm install'"
    fi
fi

echo ""

# ================================================
# Setup Complete
# ================================================

echo "================================================"
echo "  Setup Complete!"
echo "================================================"
echo ""
echo "What was installed/configured:"
echo ""
command -v brew &> /dev/null && echo "  ✓ Homebrew"
command -v node &> /dev/null && echo "  ✓ Node.js ($(node --version))"
command -v gh &> /dev/null && echo "  ✓ GitHub CLI"
[[ -d "/Applications/Cursor.app" ]] && echo "  ✓ Cursor"
command -v claude &> /dev/null && echo "  ✓ Claude Code CLI"
[[ -d "$PM_WORKFLOW_DIR" ]] && echo "  ✓ PM Workflow repo ($PM_WORKFLOW_DIR)"
[[ -f "$MCP_CONFIG_FILE" ]] && echo "  ✓ MCP Configuration"
echo ""
echo "================================================"
echo "  Next Steps"
echo "================================================"
echo ""
echo "1. Open Cursor and install the Claude Code extension:"
echo "   → Press Cmd + Shift + X"
echo "   → Search for 'Claude Code'"
echo "   → Click Install"
echo ""
echo "2. Open the project in Cursor:"
echo "   → File > Open Folder"
echo "   → Select: $PM_WORKFLOW_DIR"
echo ""
echo "3. Click the Claude icon in the sidebar, then run:"
echo "   /onboard"
echo ""
echo "4. Try your first daily standup:"
echo "   /today"
echo ""
echo "================================================"
echo ""
