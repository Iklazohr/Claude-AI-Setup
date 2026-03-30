#!/bin/bash
#
# Setup Claude AI - Global configuration for a new PC
# Usage: curl -fsSL https://raw.githubusercontent.com/Iklazohr/Claude-AI-Setup/main/setup-claude.sh | bash
#
# Run once, every Claude Code session gets the same tools and settings.
# Everything is installed globally (user-level).
#

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

print_step()    { echo -e "\n${BLUE}[STEP]${NC} $1"; }
print_success() { echo -e "${GREEN}[OK]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[!]${NC} $1"; }
print_error()   { echo -e "${RED}[ERROR]${NC} $1"; }

echo -e "${GREEN}"
echo "============================================"
echo "  Setup Claude AI - New PC (Global)"
echo "============================================"
echo -e "${NC}"

# ============================================================
# 1. Model: opusplan (Opus for planning, Sonnet for code)
#    Saved globally so every session uses it
# ============================================================
print_step "1/5 - Setting global model to opusplan (Opus plan + Sonnet code)"
if command -v claude &> /dev/null; then
    claude config set --global model opusplan 2>/dev/null && print_success "Global model set to opusplan" || {
        print_warning "Could not set via config. Set manually in Claude Code: /model opusplan"
    }
else
    print_warning "Claude CLI not found. Set manually: /model opusplan"
fi

# ============================================================
# 2. framer-motion (motion) - installed globally
# ============================================================
print_step "2/5 - Installing framer-motion (motion) globally"
if command -v npm &> /dev/null; then
    npm install -g motion
    print_success "motion installed globally"
else
    print_error "npm not found. Install Node.js first: https://nodejs.org/"
fi

# ============================================================
# 3. UI UX Pro Max Skill - installed globally
# ============================================================
print_step "3/5 - Installing UI UX Pro Max Skill globally"
if command -v npm &> /dev/null; then
    npm install -g uipro-cli
    print_success "uipro-cli installed globally"
else
    print_error "npm not found"
fi

# ============================================================
# 4. Magic MCP (21st.dev) - user scope = available in every session
# ============================================================
print_step "4/5 - Configuring Magic MCP globally (21st.dev)"
MAGIC_API_KEY="01d7ad2bb61cbb9f02c6a57c9ea5409143866f610cb882b1871cee97f2d6a271"

if command -v claude &> /dev/null; then
    claude mcp add magic \
        --scope user \
        --env API_KEY="$MAGIC_API_KEY" \
        -- npx -y @21st-dev/magic@latest
    print_success "Magic MCP configured (user scope - available in every session)"
else
    print_warning "Claude CLI not found. Run manually:"
    echo "  claude mcp add magic --scope user --env API_KEY=\"$MAGIC_API_KEY\" -- npx -y @21st-dev/magic@latest"
fi

# ============================================================
# 5. notebooklm-py - installed globally via pip
# ============================================================
print_step "5/5 - Installing notebooklm-py globally"
PIP_CMD=$(command -v pip3 2>/dev/null || command -v pip 2>/dev/null || true)

if [ -n "$PIP_CMD" ]; then
    $PIP_CMD install "notebooklm-py[browser]"
    python -m playwright install chromium
    print_success "notebooklm-py installed globally"
else
    print_error "pip not found. Install Python 3.10+: https://python.org/"
fi

# ============================================================
# Done
# ============================================================
echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  Global setup complete!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo "Everything is installed globally. Every new Claude Code session will have:"
echo "  - Model: opusplan (Opus plans, Sonnet codes)"
echo "  - Magic MCP (21st.dev) for AI-generated UI components"
echo "  - uipro-cli for UI UX Pro Max Skill"
echo "  - motion (framer-motion) for animations"
echo "  - notebooklm-py for Google NotebookLM"
echo ""
echo "One-time setup still needed:"
echo "  - Authenticate with Google NotebookLM: notebooklm login"
echo ""
