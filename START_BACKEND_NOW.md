# 🚀 START BACKEND - Step by Step

## ✅ Method 1: Double-Click RUN.bat (Easiest!)

1. **Go to project folder:**
   `C:\Users\HP\OneDrive\Desktop\StudentManagementSystem`

2. **Double-click `RUN.bat`**

3. **Wait for:**
   ```
   Started StudentManagementSystemApplication
   ```

4. **Keep the window open!** (Don't close it)

---

## ✅ Method 2: PowerShell Command

**Open PowerShell in project folder:**

```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
.\mvnw.cmd spring-boot:run
```

**Wait for:** `Started StudentManagementSystemApplication`

---

## ⚠️ Common Issues & Fixes

### Issue 1: "JAVA_HOME not found"
**Fix:** The RUN.bat already sets it, but if using PowerShell:
```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
```

### Issue 2: "Port 8080 already in use"
**Fix:** Another app is using port 8080
- Close other applications
- Or change port in `application.properties`:
  ```properties
  server.port=8081
  ```

### Issue 3: "Database connection failed"
**Fix:** Check MySQL is running and password is correct
1. Make sure MySQL is installed and running
2. Check `application.properties` line 7:
   ```properties
   spring.datasource.password=your_actual_mysql_password
   ```
   (Change `root` to your actual MySQL password)

### Issue 4: "Maven wrapper not found"
**Fix:** Make sure you're in the project root folder
```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem
```

### Issue 5: Backend starts but crashes
**Check the error message:**
- Database connection error → Fix MySQL password
- Port already in use → Change port or close other app
- Java version issue → Should work with Java 24

---

## ✅ Verify Backend is Running

**Test in browser:**
1. Open browser
2. Go to: `http://localhost:8080/api/students`
3. **Should see:** `[]` or list of students
4. **If "This site can't be reached"** → Backend not running

---

## 📋 What You Should See

**When backend starts successfully:**

```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.2.0)

... (lots of startup messages) ...

Started StudentManagementSystemApplication in X.XXX seconds
```

**This means backend is running! ✅**

---

## 🎯 Quick Checklist

- [ ] MySQL is installed and running
- [ ] MySQL password is correct in `application.properties`
- [ ] Java is installed (you have Java 24 ✅)
- [ ] You're in the project root folder
- [ ] Port 8080 is not used by another app
- [ ] Backend terminal shows "Started StudentManagementSystemApplication"

---

## 🆘 Still Not Starting?

**Share the error message you see:**
1. Copy the error from the terminal
2. Or take a screenshot
3. I'll help you fix it!

**Most common:**
- Database password wrong → Fix in `application.properties`
- MySQL not running → Start MySQL service
- Port in use → Change port or close other app

---

## 💡 Remember

**Backend must stay running!**
- Keep the terminal window open
- Don't close it
- If you close it, backend stops!

**To stop backend:**
- Press `Ctrl + C` in the terminal

