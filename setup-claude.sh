#!/bin/bash
#
# Setup Claude AI - Configurazione completa per un nuovo PC
# Uso: curl -fsSL https://raw.githubusercontent.com/Iklazohr/Claude-AI-Setup/main/setup-claude.sh | bash
#
# Modello: opusplan = Opus per pianificare, Sonnet per scrivere codice
# Installa direttamente tutti i tool senza bisogno di clonare la repo.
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
echo "  Setup Claude AI - Nuovo PC"
echo "============================================"
echo -e "${NC}"

# ============================================================
# 1. Modello: /model opusplan (Opus per plan, Sonnet per code)
# ============================================================
print_step "1/5 - Modello Claude Opus Plan (Opus plan + Sonnet code)"
if command -v claude &> /dev/null; then
    claude config set model opusplan 2>/dev/null && print_success "Modello impostato su opusplan" || {
        print_warning "Imposta manualmente in Claude Code: /model opusplan"
    }
else
    print_warning "Claude CLI non trovato. Imposta manualmente: /model opusplan"
fi

# ============================================================
# 2. framer-motion (motion)
# ============================================================
print_step "2/5 - Installazione framer-motion (motion)"
if command -v npm &> /dev/null; then
    npm install motion
    print_success "motion installato"
else
    print_error "npm non trovato. Installa Node.js: https://nodejs.org/"
fi

# ============================================================
# 3. UI UX Pro Max Skill
# ============================================================
print_step "3/5 - Installazione UI UX Pro Max Skill"
if command -v npm &> /dev/null; then
    npm install -g uipro-cli
    print_success "uipro-cli installato"
else
    print_error "npm non trovato"
fi

# ============================================================
# 4. Magic MCP (21st.dev)
# ============================================================
print_step "4/5 - Configurazione Magic MCP (21st.dev)"
MAGIC_API_KEY="01d7ad2bb61cbb9f02c6a57c9ea5409143866f610cb882b1871cee97f2d6a271"

if command -v claude &> /dev/null; then
    claude mcp add magic \
        --scope user \
        --env API_KEY="$MAGIC_API_KEY" \
        -- npx -y @21st-dev/magic@latest
    print_success "Magic MCP configurato"
else
    print_warning "Claude CLI non trovato. Esegui manualmente:"
    echo "  claude mcp add magic --scope user --env API_KEY=\"$MAGIC_API_KEY\" -- npx -y @21st-dev/magic@latest"
fi

# ============================================================
# 5. notebooklm-py
# ============================================================
print_step "5/5 - Installazione notebooklm-py"
PIP_CMD=$(command -v pip3 2>/dev/null || command -v pip 2>/dev/null || true)

if [ -n "$PIP_CMD" ]; then
    $PIP_CMD install "notebooklm-py[browser]"
    python3 -m playwright install chromium 2>/dev/null || true
    print_success "notebooklm-py installato"
    echo "  Autenticati con: notebooklm login"
else
    print_error "pip non trovato. Installa Python 3.10+: https://python.org/"
fi

# ============================================================
# Riepilogo
# ============================================================
echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  Setup completato!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo "Prossimi passi:"
echo "  1. Apri Claude Code ed esegui: /model opusplan"
echo "  2. Autenticati con Google: notebooklm login"
echo "  3. In un progetto: uipro init --ai claude"
echo ""
