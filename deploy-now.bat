@echo off
title Dua Finder — Auto Deploy
echo.
echo   ☽  Dua Finder Auto Deploy to Netlify
echo   ─────────────────────────────────────
echo.

set TOKEN=nfp_KisVYTbB3kczAzeEBHAfvNpQXLTExsJnbe31

echo   Step 1: Installing Netlify CLI...
call npm install -g netlify-cli 2>nul

echo   Step 2: Deploying...
set NETLIFY_AUTH_TOKEN=%TOKEN%
call netlify deploy --dir="%~dp0" --prod --message "Dua Finder v2"

echo.
echo   ✓ Done! Visit: https://duafinder.netlify.app
echo   ⚙ Admin: https://duafinder.netlify.app/admin.html
echo.
pause
