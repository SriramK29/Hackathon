# 🌟 Accessible Public Service Form Assistant

An open-access web application designed to help users with disabilities fill out forms using OCR, voice input, text-to-speech, and multi-language translation. **No login required!**

## 📋 Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Database Setup](#database-setup)
- [Running the Application](#running-the-application)
- [Project Structure](#project-structure)
- [API Endpoints](#api-endpoints)
- [Accessibility Features](#accessibility-features)
- [Usage Guide](#usage-guide)
- [Troubleshooting](#troubleshooting)


## ✨ Features

### Core Functionality
- **No Authentication Required**: Open access for all users - no sign-ups or logins

### Accessibility Features


## 🛠 Tech Stack

### Frontend

### Backend


## 📋 Prerequisites

Before running this application, ensure you have the following installed:

1. **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
2. **MySQL** (v5.7 or higher) - [Download](https://dev.mysql.com/downloads/mysql/)
3. **Git** (optional) - [Download](https://git-scm.com/downloads)


## 📥 Installation

### Step 1: Clone or Extract the Project

If using Git:
```bash
git clone <repository-url>
cd hachathon
```

If downloaded as ZIP:

### Step 2: Install Backend Dependencies

```bash
cd backend
npm install
```

This will install:

### Step 3: Configure Environment Variables

1. Open `backend/.env` file
2. Update the following values:

```env
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=accessible_forms
JWT_SECRET=your_secret_key_change_this
```

**Important**: Replace `your_mysql_password` with your actual MySQL root password.


## 🗄 Database Setup

### Method 1: Using MySQL Workbench (GUI)

1. Open **MySQL Workbench**
2. Connect to your MySQL server
3. Click **File** → **Open SQL Script**
4. Select `database.sql` from the project root
5. Click **Execute** (⚡ icon)

### Method 2: Using Command Line

```bash
# Login to MySQL
mysql -u root -p

# Enter your password when prompted

# Run the SQL file
source /path/to/project/database.sql

# Verify database creation
SHOW DATABASES;
USE accessible_forms;
SHOW TABLES;

# Exit MySQL
EXIT;
```

### Method 3: Using phpMyAdmin

1. Open **phpMyAdmin** in browser
2. Click **Import** tab
3. Choose `database.sql` file
4. Click **Go**

### Verify Database

Run these commands in MySQL:

```sql
USE accessible_forms;
DESCRIBE users;
DESCRIBE forms;
```

You should see the table structures.


## 🚀 Running the Application

### Step 1: Start the Backend Server

```bash
# Navigate to backend folder
cd backend

# Start the server
npm start

# For development with auto-reload (optional)
npm run dev
```

You should see:
```
🚀 Server running on http://localhost:5000
✅ MySQL Database connected successfully
```

### Step 2: Start the Frontend

**Option A: Using Live Server (Recommended)**

1. Install **Live Server** extension in VS Code
2. Right-click on `frontend/index.html`
3. Select **Open with Live Server**
4. Browser will open at `http://127.0.0.1:5500/frontend/index.html`

**Option B: Using Python HTTP Server**

```bash
# Navigate to frontend folder
cd frontend

# Python 3
python -m http.server 8000

# Open browser to http://localhost:8000
```

**Option C: Direct File Access**

1. Navigate to `frontend` folder
2. Double-click `index.html`
3. Opens in default browser

**Note**: Some features (like file upload) work best with a local server.


## 📁 Project Structure

```
accessible-form-assistant/
│
├── backend/
│   ├── routes/
│   │   ├── userRoutes.js      # Authentication endpoints
│   │   └── formRoutes.js      # Form upload/management
│   ├── uploads/               # Uploaded form images (auto-created)
│   ├── server.js              # Express server
│   ├── db.js                  # MySQL connection
│   ├── package.json           # Dependencies
│   └── .env                   # Environment variables
│
├── frontend/
│   ├── css/
│   │   └── style.css          # Complete styling
│   ├── js/
│   │   └── script.js          # All functionality
│   ├── index.html             # Landing page
│   └── dashboard.html         # Main application
│
├── database.sql               # Database schema
└── README.md                  # This file
```


## 🔌 API Endpoints

### Authentication

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/register` | Register new user |
| POST | `/api/login` | Login user |
| PUT | `/api/settings/:userId` | Update user settings |

### Forms

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/upload-form` | Upload form image |
| GET | `/api/forms/:userId` | Get user's forms |
| PUT | `/api/forms/:formId` | Update form data |
| DELETE | `/api/forms/:formId` | Delete form |


## ♿ Accessibility Features

### WCAG 2.1 Compliance

✅ **Level AA Compliant**

### Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| **Ctrl/Cmd + Plus** | Zoom In |
| **Ctrl/Cmd + Minus** | Zoom Out |
| **Ctrl/Cmd + H** | Toggle High Contrast |
| **Ctrl/Cmd + R** | Read Aloud |
| **Tab** | Navigate elements |
| **Enter/Space** | Activate buttons |
| **Escape** | Close modals |


## 📖 Usage Guide

### For New Users

1. **Register Account**
   - Click "Register" on landing page
   - Fill in name, email, password
   - Select preferred language
   - Click "Create Account"

2. **Login**
   - Click "Login" on landing page
   - Enter email and password
   - Click "Login"

### Using the Application

**Step 1: Upload Form**
1. Go to Dashboard
2. Drag & drop image or click "Select File"
3. Supported formats: JPG, PNG, GIF, BMP
4. Max size: 10MB

**Step 2: Extract Text**
1. Click "Extract Text" button
2. Wait for OCR processing
3. Extracted text appears in editable box

**Step 3: Translate (Optional)**
1. Select language from dropdown
2. Click "Translate" button
3. Translated text appears below

**Step 4: Listen to Text**
1. Click "Read Aloud" button (🔊 icon)
2. Adjust speed in Settings
3. Click stop button to pause

**Step 5: Voice Input**
1. Click microphone button
2. Start speaking
3. Text appears in transcript box
4. Click again to stop

### Accessibility Settings

1. Go to "Accessibility Settings" in sidebar
2. Adjust:
   - **Text Size**: 14px to 32px
   - **Speech Speed**: 0.5x to 2.0x
   - **High Contrast**: On/Off
   - **Preferred Language**
3. Click "Save Settings"


## 🐛 Troubleshooting

### Database Connection Error

**Error**: "Database connection failed"

**Solution**:
1. Verify MySQL is running
2. Check credentials in `.env` file
3. Ensure database exists: `USE accessible_forms;`

### Port Already in Use

**Error**: "Port 5000 is already in use"

**Solution**:
```bash
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:5000 | xargs kill -9
```

Or change port in `.env`:
```env
PORT=5001
```

### OCR Not Working

**Error**: Text extraction fails

**Solution**:
1. Ensure image is clear and high quality
2. Check internet connection (Tesseract.js downloads workers)
3. Try different image format
4. Ensure image contains text

### Speech Recognition Not Working

**Error**: "Speech recognition not supported"

**Solution**:

### File Upload Fails

**Error**: "No file uploaded"

**Solution**:
1. Check file size < 10MB
2. Use supported formats: JPG, PNG, GIF, BMP
3. Ensure backend server is running


## 🎨 Design Philosophy

### Accessibility First

### Simplicity Always

### Modern & Professional


## 🔒 Security Features



## 📱 Browser Support

| Browser | Support |
|---------|---------|
| Chrome | ✅ Full Support |
| Edge | ✅ Full Support |
| Firefox | ⚠️ Limited (No Speech Recognition) |
| Safari | ⚠️ Limited (No Speech Recognition) |
| Mobile Chrome | ✅ Full Support |
| Mobile Safari | ⚠️ Limited |


## 📝 Testing the Application

### Test User Account

For testing, you can register a new account or use:


### Test Forms

1. Take a photo of any form document
2. Or use sample government forms (search online)
3. Upload and test OCR extraction


## 🎯 Key Features Demonstration

1. **Upload**: Test with bank form, tax form, or application
2. **OCR**: Watch automatic text extraction
3. **Translation**: Try different languages
4. **TTS**: Listen to form content
5. **Voice Input**: Fill fields using speech
6. **Zoom**: Test text size controls
7. **High Contrast**: Toggle theme
8. **History**: View past uploaded forms


## 🚀 Production Deployment

### Backend Deployment (Heroku/Railway/Render)

1. Update `API_BASE_URL` in `frontend/js/script.js`
2. Set environment variables on hosting platform
3. Deploy backend code

### Frontend Deployment (Netlify/Vercel)

1. Update API URL
2. Deploy frontend folder
3. Test all features


## 📄 License

MIT License - Feel free to use and modify


## 👥 Support

For issues or questions:
1. Check troubleshooting section
2. Review console logs
3. Verify all prerequisites installed
4. Ensure database is properly configured


## 🎉 Congratulations!

You now have a fully functional Accessible Public Service Form Assistant!

🌟 **Key Highlights**:

**Happy Coding! 🚀**
