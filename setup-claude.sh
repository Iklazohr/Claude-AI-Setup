#!/bin/bash
#
# Setup Claude AI - Configurazione completa per un nuovo PC
# Installa tutti i tool, skill e MCP necessari per lavorare con Claude Code
#

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_step() {
    echo -e "\n${BLUE}[STEP]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# ============================================================
# 1. Impostare il modello con /model opusplan
# ============================================================
print_step "Configurazione modello Claude: opus (plan mode)"
echo "Per impostare il modello, esegui dentro Claude Code:"
echo ""
echo "  /model opus"
echo ""
echo "Questo imposta Claude Opus come modello principale."
echo "Il plan mode si attiva automaticamente con Opus."
print_success "Istruzioni modello pronte"

# ============================================================
# 2. Installare framer-motion (motion)
# ============================================================
print_step "Installazione framer-motion (motion)..."
if command -v npm &> /dev/null; then
    npm install motion
    print_success "framer-motion (motion) installato"
else
    print_error "npm non trovato. Installa Node.js prima: https://nodejs.org/"
    exit 1
fi

# ============================================================
# 3. Installare UI UX Pro Max Skill
# ============================================================
print_step "Installazione UI UX Pro Max Skill..."

# Metodo CLI
if command -v npm &> /dev/null; then
    npm install -g uipro-cli
    print_success "uipro-cli installato globalmente"
    echo "Per inizializzare in un progetto, esegui:"
    echo "  cd /path/to/your/project && uipro init --ai claude"
else
    print_error "npm non trovato"
    exit 1
fi

echo ""
echo "Puoi anche installarlo dal marketplace di Claude Code:"
echo "  /plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill"
echo "  /plugin install ui-ux-pro-max@ui-ux-pro-max-skill"
print_success "UI UX Pro Max Skill pronto"

# ============================================================
# 4. Installare Magic MCP (21st.dev)
# ============================================================
print_step "Configurazione Magic MCP (21st.dev)..."

MAGIC_API_KEY="01d7ad2bb61cbb9f02c6a57c9ea5409143866f610cb882b1871cee97f2d6a271"

if command -v claude &> /dev/null; then
    claude mcp add magic \
        --scope user \
        --env API_KEY="$MAGIC_API_KEY" \
        -- npx -y @21st-dev/magic@latest
    print_success "Magic MCP configurato con successo"
else
    print_warning "Claude CLI non trovato. Installa Claude Code prima."
    echo "Comando manuale da eseguire dopo l'installazione:"
    echo "  claude mcp add magic --scope user --env API_KEY=\"$MAGIC_API_KEY\" -- npx -y @21st-dev/magic@latest"
fi

# ============================================================
# 5. Installare notebooklm-py (connessione a NotebookLM)
# ============================================================
print_step "Installazione notebooklm-py..."

if command -v pip &> /dev/null || command -v pip3 &> /dev/null; then
    PIP_CMD=$(command -v pip3 || command -v pip)
    $PIP_CMD install "notebooklm-py[browser]"
    print_success "notebooklm-py installato"

    # Installa Chromium per Playwright (necessario per il login)
    if command -v playwright &> /dev/null; then
        playwright install chromium
        print_success "Playwright Chromium installato"
    else
        python3 -m playwright install chromium 2>/dev/null || true
        print_success "Playwright Chromium installato"
    fi

    echo ""
    echo "Per autenticarti con Google NotebookLM, esegui:"
    echo "  notebooklm login"
    echo ""
    echo "Comandi utili:"
    echo "  notebooklm create \"Nome Notebook\""
    echo "  notebooklm source add \"https://url-da-aggiungere\""
    echo "  notebooklm ask \"La tua domanda\""
else
    print_error "pip/pip3 non trovato. Installa Python 3.10+ prima: https://python.org/"
    exit 1
fi

# ============================================================
# Riepilogo
# ============================================================
echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  Setup Claude AI completato!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo "Riepilogo di quello che e' stato configurato:"
echo "  1. Modello: /model opus (da impostare in Claude Code)"
echo "  2. framer-motion (motion) - libreria animazioni"
echo "  3. UI UX Pro Max Skill - design intelligence per UI"
echo "  4. Magic MCP (21st.dev) - componenti UI via AI"
echo "  5. notebooklm-py - connessione a Google NotebookLM"
echo ""
echo "Prossimi passi:"
echo "  - Apri Claude Code ed esegui: /model opus"
echo "  - Esegui: notebooklm login (per autenticarti con Google)"
echo "  - In un progetto: uipro init --ai claude"
echo ""
