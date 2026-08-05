#!/bin/bash
# ═══════════════════════════════════════════════════
#  Dua Finder — One Command Auto Deploy to Netlify
#  Run: bash deploy-now.sh
# ═══════════════════════════════════════════════════
set -e

GREEN='\033[0;32m'
GOLD='\033[0;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'
BOLD='\033[1m'

clear
echo ""
echo -e "${GOLD}${BOLD}  ☽  Dua Finder — Auto Deploy${NC}"
echo -e "  ─────────────────────────────────"
echo ""

TOKEN="nfp_KisVYTbB3kczAzeEBHAfvNpQXLTExsJnbe31"
SITE_ID="duafinder"
DIR="$(cd "$(dirname "$0")" && pwd)"

echo -e "  ${CYAN}Step 1:${NC} Checking Node.js..."
if ! command -v node &>/dev/null; then
  echo -e "  ${RED}✗ Node.js not found.${NC} Download from nodejs.org then re-run."
  exit 1
fi
echo -e "  ${GREEN}✓ Node.js $(node -v) found${NC}"

echo -e "  ${CYAN}Step 2:${NC} Installing Netlify CLI..."
npm install -g netlify-cli --silent 2>/dev/null || true
echo -e "  ${GREEN}✓ Netlify CLI ready${NC}"

echo -e "  ${CYAN}Step 3:${NC} Deploying to Netlify..."
echo ""

cd "$DIR"

RESULT=$(NETLIFY_AUTH_TOKEN="$TOKEN" netlify deploy \
  --dir="." \
  --prod \
  --message "Dua Finder v2 — Improved" \
  --json 2>&1)

# Extract URL from output
DEPLOY_URL=$(echo "$RESULT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('deploy_url',''))" 2>/dev/null || \
             echo "$RESULT" | grep -o 'https://[a-z0-9-]*\.netlify\.app' | head -1)

if [[ "$DEPLOY_URL" == *"netlify.app"* ]] || [[ "$DEPLOY_URL" == *"netlify.com"* ]]; then
  echo ""
  echo -e "  ${GREEN}${BOLD}✓ DEPLOYED SUCCESSFULLY!${NC}"
  echo ""
  echo -e "  🌐 Live URL: ${GOLD}${BOLD}https://duafinder.netlify.app${NC}"
  echo -e "  ⚙️  Admin:   ${CYAN}https://duafinder.netlify.app/admin.html${NC}"
  echo ""
  echo -e "  ${GOLD}Next steps:${NC}"
  echo -e "  1. Open admin panel → enter your API key"
  echo -e "  2. Set up Stripe payment links"
  echo -e "  3. Share in Islamic WhatsApp groups!"
  echo ""
else
  echo -e "  ${RED}Deploy output:${NC}"
  echo "$RESULT" | head -20
  echo ""
  echo -e "  ${GOLD}If error, try manual drag & drop:${NC}"
  echo -e "  → netlify.com → Sites → drag this folder"
fi
