# 🧪 TESTING GUIDE - Accessible Form Assistant (Enhanced)

## Quick Test - 5 Minutes

### Prerequisites
- ✅ Backend running on port 5000
- ✅ Frontend accessible on port 8000
- ✅ Chrome or Edge browser recommended

### Step-by-Step Test

#### 1. Open Application (30 seconds)
```
Navigate to: http://localhost:8000/app.html
Expected: Clean interface with upload area visible
```

#### 2. Upload a Form Image (30 seconds)
```
Action: Drag & drop OR click "Select File"
File types: JPG, PNG, GIF, BMP
Expected: Image preview shown, buttons enabled
```

#### 3. Extract Text - OCR (45 seconds)
```
Action: Click "Extract Text" button
Expected: 
  - Loading indicator appears (0-100%)
  - Text extracted and displayed in card
  - Both Extract and Translate buttons enabled
```

#### 4. Test Translation to Tamil (1 minute)
```
Action: 
  1. Select "Tamil (தமிழ்)" from language dropdown
  2. Click "Translate" button
Expected:
  - Loading appears
  - Translated text shown in second card
  - Text is in Tamil script
```

#### 5. Test Text-to-Speech (45 seconds)
```
Action:
  1. Adjust "Speech Speed" slider to 1.0x (middle)
  2. Click "Read Aloud" (🔊) button
Expected:
  - Button changes to "Stop Reading"
  - Browser speaks the text in Tamil accent
  - Volume increases proportionally
Runtime: ~5-10 seconds for normal text
```

#### 6. Test Voice Input (1 minute)
```
Action:
  1. Scroll to "Fill Form Using Voice" section
  2. Click microphone button (🎤 "Click to Speak")
  3. Speak a few words clearly
  4. Click again to stop
Expected:
  - Button shows "Listening..."
  - Your words appear in transcript box in real-time
  - Works in Tamil if selected language is Tamil
```

#### 7. Test High Contrast Mode (30 seconds)
```
Action: Click contrast toggle button (🌓) 
Expected:
  - Background turns black
  - Text turns white
  - Buttons turn bright colors
  - Colors match WCAG AAA standards
Action: Click again to toggle off
Expected: Colors return to normal
```

#### 8. Test Zoom Controls (30 seconds)
```
Action: Click zoom in button (🔍+) multiple times
Expected: Text gets progressively larger (max 32px)
Action: Click zoom out button (🔍-) multiple times
Expected: Text gets progressively smaller (min 14px)
Keyboard: Try Ctrl/Cmd + Plus and Ctrl/Cmd + Minus
Expected: Zoom also works via keyboard shortcuts
```

#### 9. Test Copy to Clipboard (30 seconds)
```
Action: Click copy icon (📋) next to "Extracted Text"
Expected: Toast notification "Text copied!"
Action: Paste somewhere (Ctrl+V) to verify
Expected: Extracted text pastes correctly
```

#### 10. Test Keyboard Shortcuts (1 minute)
```
Shortcut: Ctrl/Cmd + Plus → Zoom in
Expected: Font size increases by 2px
Shortcut: Ctrl/Cmd + Minus → Zoom out
Expected: Font size decreases by 2px
Shortcut: Ctrl/Cmd + H → High Contrast
Expected: Theme toggles black/normal
Shortcut: Ctrl/Cmd + R → Read Aloud
Expected: Text-to-speech starts
Shortcut: Ctrl/Cmd + V → Voice Input
Expected: Microphone starts/stops recording
```

---

## Comprehensive Feature Test

### OCR Testing
✅ **Test with Different Images**:
- [ ] Blurry form (should warn about clarity)
- [ ] Multiple-column text (should extract all)
- [ ] Handwritten text (OCR may struggle - expected behavior)
- [ ] Form with tables (should extract structure)
- [ ] 10MB file (should reject - shows error)
- [ ] JPEG, PNG, GIF, BMP formats (all should work)

### Translation Testing
✅ **Test All Languages** (Select and Translate):
- [ ] English (en) - no translation, shows original
- [ ] Tamil (ta) - should translate to தமிழ்
- [ ] Hindi (hi) - should translate to हिंदी
- [ ] Spanish (es) - should translate to Español
- [ ] French (fr) - should translate to Français
- [ ] German (de) - should translate to Deutsch
- [ ] Chinese (zh) - should translate to 中文
- [ ] Arabic (ar) - should translate to العربية
- [ ] Portuguese (pt) - should translate to Português
- [ ] Russian (ru) - should translate to Русский
- [ ] Japanese (ja) - should translate to 日本語

### Text-to-Speech Testing
✅ **Test Speech with Different Languages**:
Language: English
- [ ] Speech in English accent
- [ ] Rate 0.8x: Slower speech
- [ ] Rate 1.0x: Normal speed
- [ ] Rate 1.2x: Faster speech

Language: Tamil
- [ ] Speech in Tamil accent
- [ ] Letter pronunciation correct
- [ ] Readable by Tamil speakers

Language: Hindi
- [ ] Speech in Hindi accent
- [ ] Letter pronunciation correct
- [ ] Unique Hindi sounds rendered

### Voice Input Testing
✅ **Test Voice Recognition**:
English Mode:
- [ ] Speak slowly: "hello world"
- [ ] Speak normally: Regular sentence
- [ ] Speak quickly: No errors

Tamil Mode:
- [ ] Support for Tamil phonetic input
- [ ] Clear microphone input

Hindi Mode:
- [ ] Support for Hindi phonetic input
- [ ] Clear microphone input

### Accessibility Testing
✅ **Keyboard Navigation Only** (No mouse):
- [ ] Tab through all controls
- [ ] Enter/Space activates buttons
- [ ] Escape stops voice input
- [ ] All features accessible via keyboard
- [ ] Focus visible at all times

✅ **Screen Reader Testing** (NVDA):
- [ ] Header announced correctly
- [ ] Upload section labeled properly
- [ ] Buttons have descriptive labels
- [ ] Extracted text announced
- [ ] Language dropdown options readable

✅ **High Contrast Mode**:
- [ ] All text readable (4.5:1 contrast ratio minimum)
- [ ] Buttons clearly visible
- [ ] Links distinguishable
- [ ] No color-only information

✅ **Zoom Testing**:
- [ ] 14px (minimum): Very small but readable
- [ ] 18px (default): Normal size
- [ ] 24px: Large format
- [ ] 32px (maximum): Extra large for low vision
- [ ] Settings persist on page reload

---

## Browser Compatibility Testing

### Desktop Browsers

#### Google Chrome (Latest)
- [ ] All features work
- [ ] OCR extraction fast
- [ ] TTS sounds natural
- [ ] Voice input works
- [ ] No console errors
Expected: ✅ Full support

#### Microsoft Edge (Latest)
- [ ] All features work
- [ ] OCR extraction fast
- [ ] TTS sounds natural
- [ ] Voice input works
- [ ] No console errors
Expected: ✅ Full support

#### Mozilla Firefox (Latest)
- [ ] OCR works
- [ ] TTS works
- [ ] Translation works
- [ ] Voice input: May not work or limited
Expected: ⚠️ Voice input limited

#### Safari (macOS Latest)
- [ ] OCR works
- [ ] TTS works
- [ ] Translation works
- [ ] Voice input: May not work or limited
Expected: ⚠️ Voice input limited

### Mobile Browsers

#### Chrome Mobile (Android)
- [ ] File upload works (camera or file)
- [ ] OCR extraction fast
- [ ] TTS works
- [ ] Voice input works
- [ ] Touch targets large (48px+)
Expected: ✅ Full support

#### Safari Mobile (iOS)
- [ ] File upload works
- [ ] OCR extraction works
- [ ] TTS works
- [ ] Voice input: Limited
- [ ] Touch targets accessible
Expected: ⚠️ Voice input limited

---

## Error Handling Testing

### Test Error Scenarios
✅ **Network Errors**:
```
Action: Turn off internet, try to translate
Expected: Error message: "Unable to translate - Network Error"
          Original text shown as fallback
```

✅ **No Microphone Permission**:
```
Action: Deny microphone permission, click voice input
Expected: Error message: "Please allow microphone access in browser settings"
```

✅ **No Speech Detected**:
```
Action: Click voice input, say nothing for 3 seconds, wait
Expected: Error message: "No speech detected. Please try again."
```

✅ **Invalid File**:
```
Action: Upload a .txt file instead of image
Expected: Error message: "Please upload a valid image file"
```

✅ **File Too Large**:
```
Action: Upload file > 10MB
Expected: Error message: "File size must be less than 10MB"
```

✅ **Poor OCR Quality**:
```
Action: Upload image with no visible text
Expected: Warning: "No text found in image. Please try another image."
```

---

## Performance Testing

### Load Time
```
Open DevTools (F12) → Network tab
Reload page
Measured:
- HTML: < 100ms
- CSS: < 100ms
- JavaScript: < 100ms
- Tesseract.js (CDN): ~1-2 seconds
Total Initial Load: ~3-4 seconds
```

### Runtime Performance
```
First OCR extraction: ~3-5 seconds
Subsequent OCR: ~2-3 seconds
Translation API call: ~500ms-1 second
TTS speech generation: Instant
Voice input latency: < 500ms transcription
```

### Browser DevTools Checks
- [ ] No console errors
- [ ] No console warnings (except 3rd party SDK)
- [ ] Memory usage stable (< 100MB)
- [ ] CPU usage low during idle
- [ ] No memory leaks on repeated extract/translate

---

## Settings Persistence Testing

✅ **LocalStorage Test**:
```
Action: 
1. Set zoom to 28px
2. Set high contrast ON
3. Set speech speed to 1.2x
4. Close browser tab completely
5. Reopen http://localhost:8000/app.html

Expected:
- Zoom remains 28px
- High contrast still ON
- Speech speed still 1.2x
All settings preserved!
```

---

## Final Checklist

### Before Going Live
- [ ] Translation API accessible (LibreTranslate)
- [ ] No JavaScript errors in console
- [ ] All buttons responsive to clicks
- [ ] OCR works on sample forms
- [ ] TTS sounds clear in English, Tamil, Hindi
- [ ] Voice input recognizes English, Tamil, Hindi
- [ ] Zoom range: 14px-32px working
- [ ] High contrast: Black/white colors sufficient
- [ ] Keyboard navigation complete
- [ ] Mobile responsive (tested at 320px, 768px, 1024px)
- [ ] Settings saved to LocalStorage
- [ ] No data sent to unknown servers (except LibreTranslate)

### Performance Targets
- [ ] Initial load: < 5 seconds
- [ ] OCR extraction: < 8 seconds
- [ ] Translation: < 2 seconds
- [ ] TTS start: < 500ms
- [ ] Voice input: Real-time (< 1 sec latency)

### Accessibility Targets
- [ ] WCAG 2.1 Level AA: ✅ Achieved
- [ ] Keyboard navigation: ✅ All features accessible
- [ ] Screen reader support: ✅ ARIA labels present
- [ ] Color contrast: ✅ 4.5:1+ ratio
- [ ] Touch target size: ✅ 48px minimum

---

## Sample Test Form Instructions

1. **Download a Sample Form**:
   - Search: "Tax Form 1040" or "Government form PDF"
   - Or use: Any printed document with multiple languages

2. **Take a Photo**:
   - Use phone camera to take clear picture
   - Good lighting essential
   - Minimal glare

3. **Upload to App**:
   - Click "Select File" or drag & drop the image
   - See preview

4. **Test All Features**:
   - Extract: See text extracted
   - Translate: Get Tamil/Hindi version
   - Read: Hear the Tamil/Hindi version
   - Voice: Speak Tamil/Hindi back to app

---

## Quick Troubleshooting

### App Doesn't Load
```
Problem: Blank page at app.html
Solution: 
1. Clear browser cache (Ctrl+Shift+Delete)
2. Check console (F12) for errors
3. Verify files exist: app.html, css/style.css, js/app.js
```

### Buttons Not Working
```
Problem: Click buttons, nothing happens
Solution:
1. Check browser console for JavaScript errors
2. Verify no pop-up blocker
3. Try different browser (Chrome recommended)
```

### OCR Not Extracting
```
Problem: "No text found in image"
Solution:
1. Image must have readable text
2. Try higher quality image
3. Try different format (JPG instead of PNG)
4. Check text isn't handwritten
```

### Translation Shows Error
```
Problem: "Unable to translate - Network Error"
Solution:
1. Check internet connection
2. LibreTranslate API might be down
3. Try translating again in 1 minute
4. Check browser console for CORS errors
```

### Voice Not Working
```
Problem: "Speech recognition not supported"
Solution:
1. Use Chrome or Edge browser only
2. Allow microphone permission
3. Check microphone works in system settings
4. No Firefox/Safari support expected
```

### TTS Sounds Robotic
```
Problem: Speech sounds unnatural
Solution:
1. Adjust speech rate slider (try 0.9x)
2. Different language may have different voice quality
3. Browser may not have ideal voice installed
4. Try different browser (Edge has better voices)
```

---

## Test Report Template

```markdown
# Test Report - Accessible Form Assistant

Date: ___________
Tester: ___________
Browser: ___________
OS: ___________

## Passed Tests
- [ ] Feature A works correctly
- [ ] Feature B works correctly

## Failed Tests
- [ ] Feature X doesn't work (describe issue)

## Issues Found
1. Issue description and steps to reproduce

## Recommendations
1. 

## Overall Rating: __/10
```

---

## Need Help?

If tests fail:
1. Check browser console (F12 → Console)
2. Look for red error messages
3. Try Chrome browser first (best compatibility)
4. Check internet connection
5. Restart backend server
6. Clear browser cache and cookies
7. Try incognito/private mode (rules out extensions)

---

**Happy Testing! 🎉**

The Accessible Form Assistant is ready for use. Test thoroughly and enjoy the enhanced features!

*Last Updated: March 4, 2026*
