# 🚀 Quick Run Guide - No Maven Installation Needed!

## ✅ Good News: Java is Installed!

Your Java version: **24.0.1** ✅

---

## Option 1: Use Maven Wrapper (Easiest - No Installation!)

I've set up a Maven Wrapper for you. Just run:

```powershell
.\mvnw.cmd spring-boot:run
```

**First time only:** It will download Maven automatically (takes 1-2 minutes).

---

## Option 2: Use Your IDE (Recommended!)

### If you have IntelliJ IDEA:
1. **Open IntelliJ IDEA**
2. **File → Open** → Select `StudentManagementSystem` folder
3. Wait for it to load (it will download Maven automatically)
4. Open: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
5. **Right-click** → **Run 'StudentManagementSystemApplication'**
6. Done! ✅

### If you have Eclipse:
1. **File → Import → Maven → Existing Maven Projects**
2. Select `StudentManagementSystem` folder
3. Click **Finish**
4. Open: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
5. **Right-click** → **Run As → Java Application**

### If you have VS Code:
1. Install **Extension Pack for Java** (if not installed)
2. Open the project folder
3. Open: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
4. Click the **▶ Run** button above `main` method

---

## Step-by-Step: Run with Maven Wrapper

1. **Make sure you're in the project root:**
   ```powershell
   cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem
   ```

2. **Run the wrapper:**
   ```powershell
   .\mvnw.cmd spring-boot:run
   ```

3. **First time:** It will download Maven (wait 1-2 minutes)

4. **Wait for:** `Started StudentManagementSystemApplication`

5. **Backend is running on:** http://localhost:8080

---

## Then Start Frontend (New Terminal)

1. **Open a NEW PowerShell window**

2. **Navigate to frontend:**
   ```powershell
   cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem\frontend
   ```

3. **Install dependencies (first time only):**
   ```powershell
   npm install
   ```

4. **Start React:**
   ```powershell
   npm start
   ```

5. **Browser opens:** http://localhost:3000

---

## Quick Test

Once both are running:
- ✅ Backend: http://localhost:8080
- ✅ Frontend: http://localhost:3000

Open browser → http://localhost:3000 → Add a student!

---

## Troubleshooting

**If `.\mvnw.cmd` doesn't work:**
- Try: `mvnw.cmd spring-boot:run` (without the `.\`)
- Or use an IDE (Option 2 above)

**If you get Java errors:**
- Your Java 24 might be too new for Spring Boot 3.2.0
- Consider using Java 17 or 21
- Or update Spring Boot version in `pom.xml`

**Which option do you want to try?**
1. Maven Wrapper (command line)
2. IDE (IntelliJ/Eclipse/VS Code)

