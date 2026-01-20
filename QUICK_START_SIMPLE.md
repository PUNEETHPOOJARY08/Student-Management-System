# 🚀 SIMPLEST WAY TO RUN - Just 3 Steps!

## ✅ You Have Java Installed - Perfect!

---

## 🎯 EASIEST METHOD: Use an IDE

### If you have IntelliJ IDEA, Eclipse, or VS Code:

**Just open the project in your IDE and click Run!**

The IDE will:
- ✅ Download Maven automatically
- ✅ Set up everything
- ✅ Run the application
- ✅ No configuration needed!

---

## 🔧 OR: Run from Command Line

### Step 1: Set JAVA_HOME (One Time Setup)

1. **Find your Java path:**
   ```powershell
   java -XshowSettings:properties -version 2>&1 | Select-String "java.home"
   ```
   
   This will show something like: `java.home = C:\Program Files\Java\jdk-24`

2. **Set JAVA_HOME:**
   - Press `Win + X` → **System** → **Advanced system settings**
   - Click **Environment Variables**
   - Under **System variables**, click **New**
   - **Name:** `JAVA_HOME`
   - **Value:** The path from step 1 (e.g., `C:\Program Files\Java\jdk-24`)
   - Click **OK** on all windows

3. **Close and reopen PowerShell** (important!)

### Step 2: Run Backend

```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem
.\mvnw.cmd spring-boot:run
```

Wait for: `Started StudentManagementSystemApplication`

### Step 3: Run Frontend (New Terminal)

```powershell
cd C:\Users\HP\OneDrive\Desktop\StudentManagementSystem\frontend
npm install
npm start
```

---

## 🎯 RECOMMENDED: Use IDE Instead!

**Which IDE do you have?**
- **IntelliJ IDEA** → Just open project and run!
- **Eclipse** → Import as Maven project and run!
- **VS Code** → Install Java extension and run!
- **None** → I'll help you set JAVA_HOME

**IDE is MUCH easier - no configuration needed!**

---

## 📝 Quick Checklist

Before running:
- [ ] MySQL is running
- [ ] Database password updated in `application.properties`
- [ ] JAVA_HOME set (if using command line)
- [ ] OR use IDE (no setup needed!)

---

## 🆘 Need Help?

**Tell me:**
1. Do you have an IDE? (IntelliJ/Eclipse/VS Code)
2. Or do you want to use command line?

I'll give you exact steps! 🚀

