# Vietnamese Sentiment Analysis App

A React Native mobile app + Flask backend for Vietnamese sentiment analysis using PhoBERT AI model.

## ✅ Current Status

- ✅ Backend Flask API running on port 5001
- ✅ React Native app with Expo
- ✅ PhoBERT model for Vietnamese sentiment analysis  
- ✅ Drawer navigation with Home & Profile screens
- ✅ CORS enabled for frontend-backend communication
- ⚙️ **Ready to Configure and Run!**

## 🏗️ Project Structure

```
Vietnamese-sentiment-app/
├── ai_backend/                  # Flask Backend API
│   ├── app.py                   # Main app (runs on :5001)
│   ├── requirements.txt         # Python dependencies
│   └── model/
│       └── sentiment_pipeline.py # PhoBERT sentiment analyzer
├── Vietnamese-sentiment/        # React Native Frontend
│   ├── config.js               # 🔑 API URL configuration
│   ├── App.js                  # Root component
│   ├── package.json
│   ├── components/
│   │   └── SentimentBadge.js   # Sentiment display component
│   ├── screens/
│   │   ├── HomeScreen.js       # Main sentiment analysis screen
│   │   └── ProfileScreen.js    # Profile screen
│   ├── navigation/
│   │   └── DrawerNavigator.js  # Drawer menu navigation
│   └── services/
│       └── api.js              # API calls to backend
├── SETUP_GUIDE.md              # Detailed setup instructions
├── START.sh                    # Quick start guide
└── README.md                   # This file
```

## 🚀 Quick Start (2 steps)

### Step 1: Configure API URL
Edit `Vietnamese-sentiment/config.js`:
```javascript
API_URL: 'http://YOUR_MACHINE_IP:5001', // ← Update this!
```

**To find your IP on macOS:**
```bash
ipconfig getifaddr en0
```

### Step 2: Run Backend & Frontend

**Terminal 1 - Backend:**
```bash
cd ai_backend
python3 app.py
```
Expected output: `Running on http://0.0.0.0:5001`

**Terminal 2 - Frontend:**
```bash
cd Vietnamese-sentiment
npm install  # (first time only)
npm start
```
Then press:
- `w` for Web (easiest for testing)
- `i` for iOS Simulator
- `a` for Android Emulator  
- `j` for Expo Go (physical device)

That's it! 🎉

## 🔌 API Endpoint

**POST** `/predict`
```bash
curl -X POST http://localhost:5001/predict \
  -H "Content-Type: application/json" \
  -d '{"text": "Tôi rất vui!"}'
```

**Response:**
```json
{
  "sentiment": "positive",
  "confidence": 0.9876
}
```

## 🛠️ Technology Stack

### Backend
- **Framework**: Flask
- **Model**: PhoBERT (wonrax/phobert-base-vietnamese-sentiment)
- **Dependencies**: transformers, torch, pyvi, underthesea
- **Port**: 5001
- **CORS**: Enabled ✅

### Frontend
- **Framework**: React Native (Expo)
- **Navigation**: React Navigation (Drawer + Stack)
- **HTTP Client**: Axios
- **UI Library**: React Native Paper
- **Language**: JavaScript/JSX
- **Target**: iOS, Android, Web

## 📝 Features

✅ Vietnamese text sentiment analysis
✅ Real-time predictions with PhoBERT AI
✅ Confidence scores (0-1)
✅ Session history tracking
✅ Drawer navigation (Home + Profile)
✅ Beautiful UI with React Native Paper
✅ Responsive design

## 📱 Screen Details

### Home Screen
- Text input for Vietnamese sentences
- "Analyze Sentiment" button
- Sentiment badge (😊 Positive, 😠 Negative, 😐 Neutral)
- Confidence percentage
- Session history with timestamps

### Profile Screen
- App info
- Model info (PhoBERT-base)
- User profile placeholder

## ⚠️ Troubleshooting

### "Cannot connect to backend"
1. Verify backend is running: `python3 app.py`
2. Check API_URL in `config.js` matches your machine IP
3. Try `http://localhost:5001` if testing on same machine
4. Check firewall isn't blocking port 5001

### "Port 5001 already in use"
```bash
lsof -i :5001  # Find what's using it
kill -9 <PID>  # Kill the process
```

### Module not found errors
```bash
cd ai_backend && pip3 install -r requirements.txt
cd Vietnamese-sentiment && npm install
```

### Model download stuck
First run downloads PhoBERT (~500MB). This can take several minutes.
Subsequent runs will be much faster.

## 📚 Detailed Setup Guide

See `SETUP_GUIDE.md` for comprehensive setup instructions, environment variables, and advanced configuration.

## 🎓 How It Works

1. User enters Vietnamese text in the app
2. Frontend sends POST request to `/predict` endpoint
3. Backend processes text with PhoBERT model
4. Model returns: `{sentiment: "positive|neutral|negative", confidence: 0-1}`
5. Frontend displays result with badge and history

## 🔐 Environment (Development)

**Network Setup:**
- Backend accessible from: `http://0.0.0.0:5001` (all interfaces)
- Frontend configurable via `config.js`
- CORS enabled for all origins (development only)

## 📦 Installation Notes

First time setup requires:
1. Python packages installation (5-10 min)
2. PhoBERT model download (5-10 min, ~500MB)
3. npm dependencies installation (2-3 min)

Subsequent runs are much faster (cached model).

## ✨ Next Steps

✅ Configure `config.js` with your machine IP
✅ Install dependencies  
✅ Run backend: `python3 app.py`
✅ Run frontend: `npm start`
✅ Test with Vietnamese text
✅ Deploy when ready!

Good luck! 🚀
│   │   └── colors.js               # Palette vui tươi (gradient xanh-hồng)
│   ├── utils/
│   │   └── formatDate.js
│   └── hooks/
│       └── useEmotionAnimation.js  # Animation vui khi có kết quả
├── .env                            # (API_URL=http://192.168.110.125:5001)
└── node_modules/