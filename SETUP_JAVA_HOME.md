# Setting JAVA_HOME on Windows

## Quick Fix: Set JAVA_HOME

### Step 1: Find Java Installation

Run this in PowerShell:
```powershell
where java
```

This will show something like: `C:\Program Files\Java\jdk-24\bin\java.exe`

### Step 2: Set JAVA_HOME

1. **Press `Win + X`** → Click **System**
2. Click **Advanced system settings** (on the right)
3. Click **Environment Variables** button
4. Under **System variables**, click **New**
5. **Variable name:** `JAVA_HOME`
6. **Variable value:** The path WITHOUT `\bin\java.exe`
   - Example: If `where java` shows `C:\Program Files\Java\jdk-24\bin\java.exe`
   - Then JAVA_HOME should be: `C:\Program Files\Java\jdk-24`
7. Click **OK**

### Step 3: Verify

1. **Close and reopen PowerShell** (important!)
2. Run:
   ```powershell
   echo $env:JAVA_HOME
   ```
3. Should show your Java path

---

## Alternative: Set JAVA_HOME Temporarily (This Session Only)

In your current PowerShell window:

```powershell
# Find Java path first
where java

# Then set JAVA_HOME (replace with your actual path)
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
```

Then run:
```powershell
.\mvnw.cmd spring-boot:run
```

---

## Or: Use IDE Instead (Easier!)

**If you have IntelliJ IDEA, Eclipse, or VS Code:**
- Just open the project in your IDE
- IDE will handle everything automatically
- No need to set JAVA_HOME manually!

---

## Quick Check: What IDE Do You Have?

Tell me which IDE you have, and I'll give you specific instructions:
- IntelliJ IDEA
- Eclipse
- VS Code
- None (I'll help you set JAVA_HOME)

