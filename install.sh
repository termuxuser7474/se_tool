#!/bin/bash

echo "🔧 Simple SE Tool - Installer for Termux/Linux"
echo "=============================================="

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Update packages
echo -e "${YELLOW}📦 Updating packages...${NC}"
pkg update -y && pkg upgrade -y

# Install required packages
echo -e "${YELLOW}📦 Installing Python and dependencies...${NC}"
pkg install -y python python-pip

# Install Python requirements
echo -e "${YELLOW}📦 Installing Flask...${NC}"
pip install flask

echo -e "${GREEN}✅ Installation completed!${NC}"
echo ""
echo -e "${YELLOW}🚀 How to use:${NC}"
echo "1. Run: python simple-se-tool.py"
echo "2. Open http://localhost:5000/admin in browser"
echo "3. In NEW TERMINAL, run: ngrok http 5000"
echo "4. Share the ngrok URL with target"
echo ""
echo -e "${YELLOW}📖 For ngrok setup:${NC}"
echo "   ngrok config add-authtoken YOUR_TOKEN"
echo ""
