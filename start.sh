#!/bin/bash

PORT=8080

# Kill any previous instance on this port
lsof -ti :$PORT | xargs kill -9 2>/dev/null

# Start server in background
cd "$(dirname "$0")"
python3 -m http.server $PORT &
SERVER_PID=$!

echo ""
echo "  ✓ CRM Acelera corriendo en http://localhost:$PORT"
echo "  Ctrl+C para detener"
echo ""

# Open browser after short delay
sleep 0.5
open "http://localhost:$PORT"

# Keep script alive (Ctrl+C stops everything)
wait $SERVER_PID
