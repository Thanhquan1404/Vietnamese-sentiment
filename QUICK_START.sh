#!/bin/bash
# Quick Copy-Paste Commands for Getting Started

# ==========================================
# SETUP (First Time Only)
# ==========================================

# 1. Install backend dependencies
cd ai_backend
pip3 install -r requirements.txt
cd ..

# 2. Install frontend dependencies
cd Vietnamese-sentiment
npm install
cd ..

# ==========================================
# RUNNING THE APP
# ==========================================

# Terminal 1: Start Backend
cd ai_backend
python3 app.py
# You should see: Running on http://0.0.0.0:5001

# Terminal 2: Start Frontend (in new terminal)
cd Vietnamese-sentiment
npm start
# Then press 'w' for Web (easiest)
# Or 'i' for iOS, 'a' for Android, 'j' for Expo Go

# ==========================================
# FINDING YOUR IP (for config.js)
# ==========================================

ipconfig getifaddr en0
# Example output: 192.168.1.100
# Use this in config.js: http://192.168.1.100:5001

# ==========================================
# QUICK TESTING
# ==========================================

# Test backend API works:
curl -X POST http://localhost:5001/predict \
  -H "Content-Type: application/json" \
  -d '{"text": "Tôi rất vui!"}'

# Expected response:
# {"sentiment":"positive","confidence":0.9876}

# ==========================================
# TROUBLESHOOTING
# ==========================================

# Port 5001 already in use?
lsof -i :5001
kill -9 <PID>  # Replace PID from output above

# Clear npm cache
npm cache clean --force
rm -rf node_modules package-lock.json
npm install

# Clear pip cache
pip3 install --upgrade pip
pip3 install -r ai_backend/requirements.txt --upgrade

# ==========================================
# FILES TO KNOW
# ==========================================

# EDIT THIS FILE:
# Vietnamese-sentiment/config.js ← Set your machine IP here!

# APP FILES:
# Vietnamese-sentiment/screens/HomeScreen.js ← Main interface
# Vietnamese-sentiment/services/api.js ← API calls
# ai_backend/app.py ← Flask server
# ai_backend/model/sentiment_pipeline.py ← PhoBERT model

# DOCUMENTATION:
# README.md ← Overview
# SETUP_GUIDE.md ← Detailed guide
# SETUP_COMPLETE.md ← What was configured
