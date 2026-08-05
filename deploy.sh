#!/bin/bash
# ═══════════════════════════════════════════
#   Dua Finder — Auto Deploy Script
#   Run: bash deploy.sh
# ═══════════════════════════════════════════

GREEN='\033[0;32m'
GOLD='\033[0;33m'
RED='\033[0;31m'
NC='\033[0m'
BOLD='\033[1m'

echo ""
echo -e "${GOLD}${BOLD}  ☽ Dua Finder — Auto Deploy${NC}"
echo "  ─────────────────────────────"
echo ""

# Check what's available
check_tool() { command -v "$1" &>/dev/null; }

# ── OPTION 1: Netlify CLI ──
if check_tool netlify; then
  echo -e "${GREEN}✓ Netlify CLI found${NC}"
  echo -e "  ${GOLD}Deploying to Netlify...${NC}"
  netlify deploy --dir=. --prod
  if [ $? -eq 0 ]; then
    echo -e "${GREEN}${BOLD}✓ Deployed to Netlify!${NC}"
    exit 0
  fi
fi

# ── OPTION 2: Surge (after login) ──
if check_tool surge; then
  echo -e "${GREEN}✓ Surge found${NC}"
  DOMAIN="duafinder-$(date +%s).surge.sh"
  echo -e "  ${GOLD}Deploying to $DOMAIN ...${NC}"
  surge . $DOMAIN
  if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}${BOLD}✓ Live at: https://$DOMAIN${NC}"
    exit 0
  fi
fi

# ── OPTION 3: Python simple server (local preview) ──
if check_tool python3; then
  PORT=8080
  echo ""
  echo -e "${GOLD}${BOLD}  Local preview mode${NC}"
  echo -e "  Open: ${GREEN}http://localhost:$PORT${NC}"
  echo -e "  Admin: ${GREEN}http://localhost:$PORT/admin.html${NC}"
  echo ""
  echo -e "  (Ctrl+C to stop)"
  python3 -m http.server $PORT
fi

echo -e "${RED}No deploy tool found. Please install: npm install -g netlify-cli${NC}"
