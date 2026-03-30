#!/bin/bash
#
# Setup Claude AI - Full configuration for a new PC
# Usage: curl -fsSL https://raw.githubusercontent.com/Iklazohr/Claude-AI-Setup/main/setup-claude.sh | bash
#
# Model: opusplan = Opus for planning, Sonnet for writing code
# Installs everything directly, no need to clone the repo.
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
echo "  Setup Claude AI - New PC"
echo "============================================"
echo -e "${NC}"

# ============================================================
# 1. Model: /model opusplan (Opus for planning, Sonnet for code)
# ============================================================
print_step "1/5 - Claude Opus Plan model (Opus plan + Sonnet code)"
if command -v claude &> /dev/null; then
    claude config set model opusplan 2>/dev/null && print_success "Model set to opusplan" || {
        print_warning "Set manually in Claude Code: /model opusplan"
    }
else
    print_warning "Claude CLI not found. Set manually: /model opusplan"
fi

# ============================================================
# 2. framer-motion (motion)
# ============================================================
print_step "2/5 - Installing framer-motion (motion)"
if command -v npm &> /dev/null; then
    npm install motion
    print_success "motion installed"
else
    print_error "npm not found. Install Node.js first: https://nodejs.org/"
fi

# ============================================================
# 3. UI UX Pro Max Skill
# ============================================================
print_step "3/5 - Installing UI UX Pro Max Skill"
if command -v npm &> /dev/null; then
    npm install -g uipro-cli
    print_success "uipro-cli installed"
else
    print_error "npm not found"
fi

# ============================================================
# 4. Magic MCP (21st.dev)
# ============================================================
print_step "4/5 - Configuring Magic MCP (21st.dev)"
MAGIC_API_KEY="01d7ad2bb61cbb9f02c6a57c9ea5409143866f610cb882b1871cee97f2d6a271"

if command -v claude &> /dev/null; then
    claude mcp add magic \
        --scope user \
        --env API_KEY="$MAGIC_API_KEY" \
        -- npx -y @21st-dev/magic@latest
    print_success "Magic MCP configured"
else
    print_warning "Claude CLI not found. Run manually:"
    echo "  claude mcp add magic --scope user --env API_KEY=\"$MAGIC_API_KEY\" -- npx -y @21st-dev/magic@latest"
fi

# ============================================================
# 5. notebooklm-py
# ============================================================
print_step "5/5 - Installing notebooklm-py"
PIP_CMD=$(command -v pip3 2>/dev/null || command -v pip 2>/dev/null || true)

if [ -n "$PIP_CMD" ]; then
    $PIP_CMD install "notebooklm-py[browser]"
    python3 -m playwright install chromium 2>/dev/null || true
    print_success "notebooklm-py installed"
    echo "  Authenticate with: notebooklm login"
else
    print_error "pip not found. Install Python 3.10+: https://python.org/"
fi

# ============================================================
# Summary
# ============================================================
echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  Setup complete!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo "Next steps:"
echo "  1. Open Claude Code and run: /model opusplan"
echo "  2. Authenticate with Google: notebooklm login"
echo "  3. In a project: uipro init --ai claude"
echo ""
