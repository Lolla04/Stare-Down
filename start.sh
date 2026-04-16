#!/bin/bash
# ===========================================
# STARE DOWN — Launch Script
# ===========================================
# Opens the game in your default browser via
# a local server (required for camera access).
# ===========================================

PORT=8765
DIR="$(cd "$(dirname "$0")" && pwd)"

# Kill any existing server on this port
lsof -ti:$PORT 2>/dev/null | xargs kill -9 2>/dev/null

echo ""
echo "  ╔═══════════════════════════════════╗"
echo "  ║        S T A R E  D O W N        ║"
echo "  ╠═══════════════════════════════════╣"
echo "  ║  Server: http://localhost:$PORT   ║"
echo "  ║  Press Ctrl+C to stop            ║"
echo "  ╚═══════════════════════════════════╝"
echo ""

# Open in browser
open "http://localhost:$PORT/index.html" 2>/dev/null || xdg-open "http://localhost:$PORT/index.html" 2>/dev/null

# Start server (foreground so Ctrl+C stops it)
cd "$DIR"
python3 -m http.server $PORT
