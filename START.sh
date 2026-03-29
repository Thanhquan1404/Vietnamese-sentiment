#!/bin/bash

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Vietnamese Sentiment App - Startup Guide${NC}\n"

# Get machine IP
MACHINE_IP=$(ipconfig getifaddr en0)
echo -e "${YELLOW}Your Machine IP:${NC} ${GREEN}$MACHINE_IP${NC}"
echo -e "${YELLOW}Backend Port:${NC} ${GREEN}5001${NC}\n"

echo -e "${YELLOW}Make sure config.js has the correct IP:${NC}"
echo -e "Vietnamese-sentiment/config.js should contain:"
echo -e "  ${GREEN}API_URL: 'http://$MACHINE_IP:5001'${NC}\n"

echo -e "${YELLOW}═══════════════════════════════════════${NC}"
echo -e "${YELLOW}To run your app:${NC}\n"

echo -e "${GREEN}Step 1: Start Backend (in Terminal 1)${NC}"
echo -e "cd ai_backend"
echo -e "python3 app.py\n"

echo -e "${GREEN}Step 2: Start Frontend (in Terminal 2)${NC}"
echo -e "cd Vietnamese-sentiment"
echo -e "npm start\n"

echo -e "${YELLOW}Step 3: Choose how to run${NC}"
echo -e "  ${GREEN}w${NC} - Web (easiest)"
echo -e "  ${GREEN}i${NC} - iOS Simulator"
echo -e "  ${GREEN}a${NC} - Android"
echo -e "  ${GREEN}j${NC} - Expo Go (scan QR code)\n"

echo -e "${YELLOW}═══════════════════════════════════════${NC}"
