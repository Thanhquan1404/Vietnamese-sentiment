# Vietnamese Sentiment App - Complete Setup Guide

## Prerequisites
- Node.js and npm installed
- Python 3.8+ installed
- Your backend AI is already running on port 5001 ✅

---

## Step 1: Find Your Machine's IP Address

### On macOS (your system):
```bash
ipconfig getifaddr en0
```
This will output something like `192.168.1.100` or `192.168.x.x`

### If you're testing on the same machine:
- **Web/Browser**: Use `http://localhost:5001`
- **iOS Simulator**: Use `http://localhost:5001`
- **Android Emulator**: Use `http://10.0.2.2:5001`
- **Physical Device/Expo Go**: Use `http://<YOUR-MACHINE-IP>:5001` (from ipconfig command above)

---

## Step 2: Configure Frontend API URL

1. Open `Vietnamese-sentiment/config.js`
2. Replace the IP address in `API_URL` with your machine's actual IP:
   ```javascript
   API_URL: 'http://192.168.1.100:5001', // ← Change 192.168.1.100 to YOUR IP
   ```

---

## Step 3: Ensure Backend is Running

Make sure your Flask backend is running:
```bash
cd ai_backend
python app.py
```

You should see:
```
 * Running on http://0.0.0.0:5001
```

---

## Step 4: Install Frontend Dependencies

```bash
cd Vietnamese-sentiment
npm install
```

---

## Step 5: Run the App

Choose based on your testing environment:

### Option A: Expo Web (Easiest for testing)
```bash
npm run web
```
Opens in browser at `http://localhost:3000`

### Option B: Expo Go (Physical device/simulator)
```bash
npm start
```
Then scan QR code with Expo Go app or press `i` for iOS / `a` for Android

### Option C: iOS Simulator
```bash
npm run ios
```

### Option D: Android Emulator
```bash
npm run android
```

---

## Troubleshooting

### "Cannot connect to backend" error
1. ✅ Check backend is running: `python app.py` should be active
2. ✅ Verify correct IP in `config.js`
3. ✅ Check firewall isn't blocking port 5001
4. ✅ For same machine testing: use `localhost` not IP address

### "No matching package version for..."
```bash
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

### Backend port 5001 already in use
```bash
# Find what's using port 5001
lsof -i :5001

# Then kill it or change port in app.py to 5002
```

### Model loading takes a long time on first run
This is normal - the PhoBERT model (~500MB) downloads on first startup. Subsequent runs are faster.

---

## Quick Test

1. Start backend:
   ```bash
   cd ai_backend && python app.py
   ```

2. In another terminal, start frontend:
   ```bash
   cd Vietnamese-sentiment && npm start
   ```

3. Test the API directly (to verify it works):
   ```bash
   curl -X POST http://localhost:5001/predict \
     -H "Content-Type: application/json" \
     -d '{"text": "Tôi rất vui!"}'
   ```

   Expected response:
   ```json
   {
     "sentiment": "positive",
     "confidence": 0.9876
   }
   ```

---

## Project Structure
```
Vietnamese-sentiment-app/
├── ai_backend/              # Flask API (runs on port 5001)
│   ├── app.py               # Main Flask app
│   ├── requirements.txt
│   └── model/sentiment_pipeline.py
├── Vietnamese-sentiment/    # React Native app
│   ├── config.js           # API configuration (UPDATE THIS!)
│   ├── services/api.js     # Calls backend
│   └── screens/HomeScreen.js
```

---

## API Endpoint

**POST** `/predict`
- Input: `{"text": "Your text here"}`
- Output: `{"sentiment": "positive/neutral/negative", "confidence": 0.0-1.0}`

---

## Environment Variables (Optional)

If you want to use environment variables (recommended for production):

1. Create `.env` in `Vietnamese-sentiment/`:
   ```
   REACT_APP_API_URL=http://192.168.1.100:5001
   ```

2. Update `config.js`:
   ```javascript
   const ENV = {
     API_URL: process.env.REACT_APP_API_URL || 'http://localhost:5001',
   };
   ```

---

## Next Steps
- ✅ Configure API URL in `config.js`
- ✅ Ensure backend is running
- ✅ Run `npm install` in Vietnamese-sentiment folder
- ✅ Start app with `npm start` or `npm run web`
- ✅ Test by entering Vietnamese text and analyzing sentiment

Good luck! 🚀
