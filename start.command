#!/bin/bash

# Navigate to script directory
cd "$(dirname "$0")"

clear
echo "========================================="
echo "  GOOGLE MAPS SCRAPER - SERVER"
echo "========================================="
echo ""
echo "Working directory: $(pwd)"
echo ""

# Activate virtual environment if it exists
if [ -d ".venv" ]; then
    echo "Activating virtual environment..."
    source .venv/bin/activate
fi

echo "Starting server..."
echo ""
echo "Interface available at:"
echo "   http://localhost:5001"
echo ""
echo "Press Ctrl+C to stop the server"
echo "========================================="
echo ""

# Start the server
python3 api_server.py

# Keep Terminal open
echo ""
echo "Server stopped. Press any key to close..."
read -n 1
