# ✅ SIMPLE RUN INSTRUCTIONS

## 🎯 Your Java is at: `C:\Program Files\Java\jdk-24`

---

## 🚀 METHOD 1: Double-Click to Run (Easiest!)

I've created a `RUN.bat` file for you!

1. **Double-click** `RUN.bat` in the project folder
2. Wait for: `Started StudentManagementSystemApplication`
3. **Keep this window open!**

**That's it!** Backend is running on http://localhost:8080

---

## 🚀 METHOD 2: PowerShell Command

Open PowerShell in the project folder and run:

```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
.\mvnw.cmd spring-boot:run
```

---

## 🚀 METHOD 3: Use IDE (Best for Development)

### IntelliJ IDEA:
1. **File → Open** → Select `StudentManagementSystem` folder
2. Wait for Maven to download (automatic)
3. Open: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
4. **Right-click** → **Run 'StudentManagementSystemApplication'**

### Eclipse:
1. **File → Import → Maven → Existing Maven Projects**
2. Select `StudentManagementSystem` folder
3. **Finish**
4. Open: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
5. **Right-click** → **Run As → Java Application**

---

## 📋 Then Start Frontend

**Open a NEW PowerShell window:**

```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem\frontend
npm install
npm start
```

Browser will open at: **http://localhost:3000**

---

## ⚙️ Before Running: Configure Database

1. Open: `src/main/resources/application.properties`
2. Update line 7 with your MySQL password:
   ```properties
   spring.datasource.password=your_mysql_password
   ```
   (Replace `root` with your actual MySQL password)

---

## ✅ Quick Test

1. Backend running? → http://localhost:8080
2. Frontend running? → http://localhost:3000
3. Open browser → http://localhost:3000
4. Click "Add New Student" → Fill form → Submit
5. See student in list! ✅

---

## 🎯 RECOMMENDED: Use `RUN.bat`

**Just double-click `RUN.bat` - it's the easiest!** 🚀

