# Fix Network Error - Step by Step

## Network Error Means: Frontend Can't Connect to Backend

---

## ✅ Step 1: Check if Backend is Running

**Look at your backend terminal:**
- Should see: `Started StudentManagementSystemApplication`
- Should NOT see any error messages

**If backend is NOT running:**
1. Open PowerShell in project folder
2. Run: `.\RUN.bat` (or use the command from earlier)
3. Wait for: `Started StudentManagementSystemApplication`

---

## ✅ Step 2: Test Backend Directly

**Open browser and go to:**
```
http://localhost:8080/api/students
```

**You should see:**
- Either: `[]` (empty array)
- Or: A list of students in JSON format
- Or: An error page (means backend is running but has issues)

**If you see "This site can't be reached":**
- Backend is NOT running
- Go back to Step 1

---

## ✅ Step 3: Check Ports

**Backend should be on:** `http://localhost:8080`
**Frontend should be on:** `http://localhost:3000`

**Make sure:**
- Backend terminal shows port 8080
- Frontend terminal shows port 3000
- No other application is using these ports

---

## ✅ Step 4: Check CORS Configuration

The backend already has CORS enabled for `http://localhost:3000`

If your frontend is on a different port, we need to update it.

---

## ✅ Step 5: Restart Both Services

**Stop everything:**
1. Press `Ctrl + C` in backend terminal
2. Press `Ctrl + C` in frontend terminal

**Start Backend:**
```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
.\mvnw.cmd spring-boot:run
```

**Wait for:** `Started StudentManagementSystemApplication`

**Start Frontend (NEW terminal):**
```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem\frontend
npm start
```

---

## ✅ Step 6: Check Browser Console

1. Open browser → Press **F12**
2. Go to **Console** tab
3. Look for red error messages
4. Common errors:
   - `ERR_CONNECTION_REFUSED` = Backend not running
   - `CORS error` = CORS configuration issue
   - `Network Error` = Can't reach backend

---

## ✅ Step 7: Check Network Tab

1. Press **F12** → **Network** tab
2. Try to add a student
3. Look for failed requests (red)
4. Click on the failed request
5. Check:
   - **Status:** Should be 200 if working
   - **Request URL:** Should be `http://localhost:8080/api/students`
   - **Response:** Shows error message

---

## 🔧 Quick Fixes

### Fix 1: Backend Not Running
```powershell
# Make sure you're in project root
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem

# Set JAVA_HOME
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"

# Run backend
.\mvnw.cmd spring-boot:run
```

### Fix 2: Port Already in Use
If port 8080 is busy, change it in `application.properties`:
```properties
server.port=8081
```

Then update `frontend/src/services/api.js`:
```javascript
const API_BASE_URL = 'http://localhost:8081/api/students';
```

### Fix 3: Firewall Blocking
- Windows Firewall might be blocking Java
- Allow Java through firewall when prompted
- Or temporarily disable firewall to test

---

## 🎯 Most Likely Issue

**90% of the time, the backend is simply not running!**

**Check:**
1. Do you have a terminal window with backend running?
2. Does it show `Started StudentManagementSystemApplication`?
3. Can you access `http://localhost:8080/api/students` in browser?

**If NO to any of these → Backend is not running!**

---

## 📋 Checklist

- [ ] Backend terminal shows "Started StudentManagementSystemApplication"
- [ ] Can access http://localhost:8080/api/students in browser
- [ ] Frontend is running on http://localhost:3000
- [ ] No firewall blocking connection
- [ ] Both services restarted recently

---

## 🆘 Still Not Working?

**Tell me:**
1. Can you access `http://localhost:8080/api/students` in browser? (Yes/No)
2. What do you see in backend terminal?
3. What error shows in browser console (F12)?

