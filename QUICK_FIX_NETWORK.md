# 🚨 QUICK FIX: Network Error

## The Problem: Backend is NOT Running!

Network error = Frontend can't connect to backend = **Backend is not running**

---

## ✅ SOLUTION: Start the Backend

### Option 1: Double-Click RUN.bat
1. Go to project folder
2. **Double-click `RUN.bat`**
3. Wait for: `Started StudentManagementSystemApplication`
4. **Keep this window open!**

### Option 2: PowerShell Command
```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
.\mvnw.cmd spring-boot:run
```

---

## ✅ Verify Backend is Running

**Test in browser:**
1. Open browser
2. Go to: `http://localhost:8080/api/students`
3. **You should see:** `[]` or a list of students
4. **If you see "This site can't be reached"** → Backend is NOT running!

---

## ✅ Then Start Frontend

**Open a NEW PowerShell window:**

```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem\frontend
npm start
```

---

## 📋 Quick Checklist

**You need TWO terminals running:**

1. **Terminal 1 (Backend):**
   - Shows: `Started StudentManagementSystemApplication`
   - Running on: `http://localhost:8080`

2. **Terminal 2 (Frontend):**
   - Shows: `Compiled successfully!`
   - Running on: `http://localhost:3000`

**Both must be running at the same time!**

---

## 🎯 Step-by-Step

1. **Start Backend:**
   - Double-click `RUN.bat`
   - Wait for startup message
   - **Don't close this window!**

2. **Test Backend:**
   - Open browser → `http://localhost:8080/api/students`
   - Should see `[]` or student list

3. **Start Frontend:**
   - Open NEW terminal
   - `cd frontend`
   - `npm start`
   - Browser opens at `http://localhost:3000`

4. **Try Adding Student:**
   - Should work now! ✅

---

## ❌ Common Mistakes

1. **Only frontend running** → Need backend too!
2. **Backend terminal closed** → Backend stopped!
3. **Wrong folder** → Make sure you're in project root
4. **Backend crashed** → Check for error messages

---

## 🆘 Still Getting Network Error?

**Check these:**

1. **Is backend terminal open?**
   - Look for terminal with "Started StudentManagementSystemApplication"
   - If no → Start it!

2. **Can you access `http://localhost:8080/api/students`?**
   - If no → Backend not running
   - If yes → Backend is working!

3. **Check browser console (F12):**
   - Look for exact error message
   - Share the error with me

---

## 💡 Remember

**Network Error = Backend Not Running**

**Solution = Start Backend!**

Double-click `RUN.bat` and keep it running! 🚀

