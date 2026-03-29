# ✅ Vietnamese Sentiment App - Setup Complete

## What has been configured:

### 1. **Frontend-Backend Connection**
   - ✅ Created `config.js` - centralized API configuration
   - ✅ Updated `api.js` - uses config file instead of hardcoded IP
   - ✅ Added error logging - better debugging information
   - ✅ CORS already enabled on backend

### 2. **Configuration Files Created**
   - `config.js` - Main API URL configuration
   - `.env.example` - Environment variable template
   - `SETUP_GUIDE.md` - Detailed step-by-step guide
   - `START.sh` - Quick start reference
   - Updated `README.md` - Complete project documentation

### 3. **App Components Ready**
   - ✅ HomeScreen - Sentiment analysis interface
   - ✅ ProfileScreen - Profile display
   - ✅ DrawerNavigator - Navigation setup
   - ✅ SentimentBadge - Sentiment display component
   - ✅ API service - Axios configured for backend calls

### 4. **Backend Ready**
   - ✅ Flask app on port 5001
   - ✅ `/predict` endpoint working
   - ✅ CORS enabled
   - ✅ PhoBERT model integrated
   - ✅ Already running (you confirmed this)

---

## ⚡ What You Need to Do Now:

### 1. Find Your Machine IP
```bash
ipconfig getifaddr en0
```
You'll get something like: `192.168.1.100` or `192.168.x.x`

### 2. Update Configuration
Open `Vietnamese-sentiment/config.js` and change:
```javascript
API_URL: 'http://YOUR_ACTUAL_IP:5001', // Replace 192.168.1.100 with your IP
```

### 3. Start Backend (if not running)
```bash
cd ai_backend
python3 app.py
```

### 4. Install Frontend Dependencies
```bash
cd Vietnamese-sentiment
npm install
```

### 5. Start Frontend
```bash
npm start
```
Then choose:
- `w` for Web (easiest for testing)
- `i` for iOS Simulator
- `a` for Android Emulator
- `j` for Expo Go (physical device - scan QR code)

---

## 🧪 Test the Connection

### Option A: Test API directly (verify backend works)
```bash
curl -X POST http://localhost:5001/predict \
  -H "Content-Type: application/json" \
  -d '{"text": "Tôi rất vui!"}'
```
Expected: `{"sentiment": "positive", "confidence": 0.98...}`

### Option B: Test from App
1. Start app with `npm start`
2. Press `w` for web
3. Enter Vietnamese text: "Tôi rất vui!"
4. Click "Phân tích cảm xúc"
5. Should see: 😊 Tích cực (Positive)

---

## 🎯 Common Issues & Fixes

| Issue | Solution |
|-------|----------|
| "Cannot connect to backend" | Update IP in `config.js` |
| "Port 5001 in use" | Kill process: `lsof -i :5001` then `kill -9 PID` |
| "Module not found" | Run `npm install` in Vietnamese-sentiment folder |
| "Python package error" | Run `pip3 install -r requirements.txt` in ai_backend |
| "Model downloading..." | Normal! First run downloads ~500MB. Just wait. |

---

## 📁 Files You Should Know About

| File | Purpose |
|------|---------|
| `Vietnamese-sentiment/config.js` | 🔑 API URL configuration - **UPDATE THIS!** |
| `Vietnamese-sentiment/services/api.js` | Backend API calls |
| `ai_backend/app.py` | Flask backend server |
| `ai_backend/model/sentiment_pipeline.py` | PhoBERT sentiment analyzer |
| `SETUP_GUIDE.md` | Detailed setup instructions |
| `START.sh` | Quick reference guide |

---

## ✨ Features Ready to Use

- 📝 Vietnamese text input
- 🧠 PhoBERT AI sentiment analysis
- 😊😐😠 Sentiment classification (Positive/Neutral/Negative)
- 📊 Confidence scores
- 📜 Session history with timestamps
- 🎨 Beautiful UI with drawer navigation
- 📱 Works on iOS, Android, and Web

---

## 🚀 You're Ready!

Your app is fully configured and ready to run. Just:
1. ✅ Update the IP in `config.js`
2. ✅ Run backend: `python3 app.py`
3. ✅ Run frontend: `npm start` (choose `w` for web)
4. ✅ Test it!

