# 🚀 QUICK START GUIDE
## Accessible Form Assistant - Open Access Version

**✨ No Login Required! ✨**  
Just upload your form and start using all features instantly.

---

## ⚡ 2-Step Setup

### 1️⃣ Backend Setup (1 minute)

```bash
# Navigate to backend folder
cd backend

# Install dependencies
npm install

# Start server
npm start
```

✅ You should see: **"Accessible Form Assistant API - Open Access"**

### 2️⃣ Frontend Setup (30 seconds)

```bash
# Navigate to frontend folder
cd frontend

# Start Python HTTP server
python -m http.server 8000
```

**Alternative**: Use VS Code Live Server extension:
- Right-click `app.html`
- Select "Open with Live Server"

🎉 **Done! Visit**: **http://localhost:8000/app.html**

---

## 🧪 Quick Test

1. **Upload** - Drag & drop a form image or click to select
2. **Extract** - Click "Extract Text" button (wait for OCR processing)
3. **Translate** - Select language → Click "Translate"
4. **Listen** - Click "Read Aloud" (🔊 icon)
5. **Voice Input** - Click microphone button → Start speaking
6. **Zoom** - Try Zoom In/Out buttons or use `Ctrl/Cmd + Plus/Minus`
7. **Contrast** - Toggle High Contrast mode or press `Ctrl/Cmd + H`

---

## 🆘 Common Issues

### ❌ "Port 5000 already in use"
```bash
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID_NUMBER> /F

# Mac/Linux
lsof -i:5000
kill -9 <PID_NUMBER>
```
Or change PORT in `backend/.env` to 5001

### ❌ "OCR not extracting text"
→ Use clear, high-quality images  
→ Ensure text is readable in the image  
→ Check internet connection (Tesseract.js needs to download)  
→ Try a different image format (JPG, PNG recommended)

### ❌ "Speech not working"
→ Use **Chrome** or **Edge** browser (best support)  
→ Allow microphone permissions when prompted  
→ Firefox and Safari have limited speech recognition support  

### ❌ "Page not loading"
→ Make sure you're visiting `/app.html` not `/index.html`  
→ Correct URL: `http://localhost:8000/app.html`  
→ Clear browser cache if needed

---

## 📋 Setup Checklist

✅ Node.js installed (v14+) - [Download](https://nodejs.org/)  
✅ Backend dependencies installed (`npm install`)  
✅ Backend server running on port 5000  
✅ Frontend server running (Python HTTP or Live Server)  
✅ Browser opened to `app.html`  

**Optional:**
- MySQL database (for persistent form history)
- Configure `backend/.env` for database connection

---

## 🎯 Important URLs

- **Application**: http://localhost:8000/app.html
- **Backend API**: http://localhost:5000
- **File Upload Endpoint**: http://localhost:5000/api/upload-form

---

## ⌨️ Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl/Cmd + Plus` or `Ctrl/Cmd + =` | Zoom In (+2px) |
| `Ctrl/Cmd + Minus` or `Ctrl/Cmd + -` | Zoom Out (-2px) |
| `Ctrl/Cmd + H` | Toggle High Contrast Mode |
| `Ctrl/Cmd + R` | Read Aloud (Text-to-Speech) |
| `Tab` | Navigate between elements |
| `Enter` or `Space` | Activate buttons |
| `Escape` | Stop voice input |

---

## 🌟 Key Features

### 🆓 No Authentication
- **Open Access** - No sign-up or login required
- **Privacy First** - No user tracking or data collection
- **Instant Use** - Start immediately when you visit the site

### ♿ Accessibility
- **Zoom Controls** - Text size from 14px to 32px
- **High Contrast Mode** - WCAG 2.1 compliant
- **Keyboard Navigation** - Full keyboard accessibility
- **Screen Reader Support** - ARIA labels throughout
- **Large Touch Targets** - Minimum 48px buttons

### 🔍 OCR (Optical Character Recognition)
- **Tesseract.js Powered** - Industry-standard OCR
- **Multiple Formats** - JPG, PNG, GIF, BMP
- **Progress Indicator** - Real-time extraction progress
- **Editable Output** - Copy or edit extracted text

### 🌐 Multi-Language Translation
- **10+ Languages** - English, Spanish, French, German, Hindi, Chinese, Arabic, Portuguese, Russian, Japanese
- **Instant Translation** - Fast processing
- **Copy to Clipboard** - Easy text copying

### 🔊 Text-to-Speech
- **Web Speech API** - Browser-native TTS
- **Adjustable Speed** - Settings saved locally
- **Stop/Resume** - Full playback control

### 🎤 Voice Input
- **Speech Recognition** - Fill forms using voice
- **Real-time Transcript** - See what you're saying
- **Visual Feedback** - Active recording indicators

---

## 📱 Browser Support

| Browser | OCR | Translation | TTS | Voice Input |
|---------|-----|-------------|-----|-------------|
| **Chrome** | ✅ | ✅ | ✅ | ✅ |
| **Edge** | ✅ | ✅ | ✅ | ✅ |
| **Firefox** | ✅ | ✅ | ✅ | ⚠️ Limited |
| **Safari** | ✅ | ✅ | ✅ | ⚠️ Limited |

**Recommendation**: Use **Google Chrome** or **Microsoft Edge** for best experience.

---

## 🔧 Advanced Configuration

### Optional: Database Setup

The application works **without a database**, but you can enable form history storage:

```bash
# Import database schema
mysql -u root -p < database.sql

# Update backend/.env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=accessible_forms
```

### Environment Variables

Create or edit `backend/.env`:

```env
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=accessible_forms
```

---

## 📞 Need Help?

1. **Check Browser Console** - Press `F12` to see JavaScript errors
2. **Check Backend Terminal** - Look for error messages in Node.js console
3. **Review README.md** - Detailed documentation available
4. **Verify Prerequisites** - Ensure Node.js is installed

---

## 🎉 You're All Set!

The **Accessible Form Assistant** is now ready to use!

**Next Steps:**
1. Upload a form image (tax form, application, bank form, etc.)
2. Extract text using OCR
3. Translate to your preferred language
4. Listen with Text-to-Speech
5. Use voice input for hands-free operation
6. Adjust accessibility settings as needed

**Privacy Note:** No user accounts means your data stays private. Forms are processed locally in your browser when possible.

---

**Happy Assisting! 🚀♿🌟**
