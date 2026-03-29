#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Vietnamese Sentiment App - Quick Start${NC}\n"

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python 3 is not installed${NC}"
    exit 1
fi

# Check if Node is installed
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js is not installed${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Found Python $(python3 --version)${NC}"
echo -e "${GREEN}✅ Found Node $(node --version)${NC}\n"

# Get machine IP
echo -e "${YELLOW}Your machine IP (for config):${NC}"
MACHINE_IP=$(ipconfig getifaddr en0)
echo -e "${GREEN}$MACHINE_IP${NC}\n"

# Ask user for IP or use detected one
read -p "Enter backend IP (press Enter to use $MACHINE_IP): " USER_IP
BACKEND_IP="${USER_IP:-$MACHINE_IP}"

echo -e "\n${YELLOW}Configuration:${NC}"
echo -e "Backend URL: ${GREEN}http://$BACKEND_IP:5001${NC}"

# Update config
echo "import { NavigationContainer } from '@react-navigation/native';
import DrawerNavigator from './navigation/DrawerNavigator';

export default function App() {
  return (
    <NavigationContainer>
      <DrawerNavigator />
    </NavigationContainer>
  );
}" > "Vietnamese-sentiment/config.js"

sed -i '' "s|'http://192.168.1.100:5001'|'http://$BACKEND_IP:5001'|g" "Vietnamese-sentiment/config.js"

echo -e "\n${YELLOW}1️⃣  Installing backend dependencies...${NC}"
cd ai_backend
pip3 install -r requirements.txt --quiet
cd ..

echo -e "${GREEN}✅ Backend dependencies installed${NC}\n"

echo -e "${YELLOW}2️⃣  Installing frontend dependencies...${NC}"
cd Vietnamese-sentiment
npm install --silent
cd ..

echo -e "${GREEN}✅ Frontend dependencies installed${NC}\n"

echo -e "${YELLOW}═══════════════════════════════════════${NC}"
echo -e "${GREEN}Setup complete!${NC}\n"

echo -e "${YELLOW}To start your app:${NC}\n"

echo -e "${GREEN}Terminal 1 - Start Backend:${NC}"
echo "cd ai_backend && python3 app.py\n"

echo -e "${GREEN}Terminal 2 - Start Frontend:${NC}"
echo "cd Vietnamese-sentiment && npm start"
echo -e "(then press ${YELLOW}w${NC} for web, ${YELLOW}i${NC} for iOS, ${YELLOW}a${NC} for Android)\n"

echo -e "${YELLOW}═══════════════════════════════════════${NC}"
