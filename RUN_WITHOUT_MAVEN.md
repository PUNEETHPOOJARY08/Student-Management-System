# Running Without Maven Command Line

Since Maven is not installed or not in your PATH, here are alternative ways to run the application:

## Option 1: Run Using IDE (Easiest - Recommended)

### Using IntelliJ IDEA:
1. **Open IntelliJ IDEA**
2. **File → Open** → Select the `StudentManagementSystem` folder
3. Wait for IntelliJ to index and recognize it as a Maven project
4. Navigate to: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
5. **Right-click** on the file → **Run 'StudentManagementSystemApplication'**
6. IntelliJ will automatically download Maven dependencies and run the app!

### Using Eclipse:
1. **File → Import → Maven → Existing Maven Projects**
2. Select the `StudentManagementSystem` folder
3. Click **Finish**
4. Navigate to: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
5. **Right-click** → **Run As → Java Application**

### Using VS Code:
1. Install **Extension Pack for Java** extension
2. Open the project folder in VS Code
3. Open: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
4. Click **Run** button above `main` method
5. Or press `F5` to run

---

## Option 2: Install Maven (For Command Line)

### Windows Installation:

1. **Download Maven:**
   - Go to: https://maven.apache.org/download.cgi
   - Download: `apache-maven-3.9.x-bin.zip`

2. **Extract:**
   - Extract to: `C:\Program Files\Apache\maven` (or any location)

3. **Add to PATH:**
   - Press `Win + X` → **System** → **Advanced system settings**
   - Click **Environment Variables**
   - Under **System Variables**, find **Path** → Click **Edit**
   - Click **New** → Add: `C:\Program Files\Apache\maven\bin`
   - Click **OK** on all windows

4. **Verify:**
   - Open **NEW** PowerShell window
   - Run: `mvn -version`
   - Should show Maven version

5. **Run application:**
   ```powershell
   mvn spring-boot:run
   ```

---

## Option 3: Use Maven Wrapper (No Installation Needed)

I can create a Maven Wrapper for you that doesn't require Maven to be installed. Let me know if you want this option!

---

## Option 4: Build and Run JAR (If Java is installed)

If you have Java installed but not Maven:

1. **Download the built JAR** (if available)
2. **Run directly:**
   ```powershell
   java -jar student-management-system-1.0.0.jar
   ```

---

## Quick Check: What Do You Have?

Run these commands to check:

```powershell
# Check Java
java -version

# Check if Maven is installed (but not in PATH)
& "C:\Program Files\Apache\maven\bin\mvn.cmd" -version
```

---

## Recommended: Use IDE

**The easiest way is to use an IDE (IntelliJ IDEA, Eclipse, or VS Code)** because:
- ✅ No Maven installation needed
- ✅ IDE handles dependencies automatically
- ✅ Easy debugging
- ✅ One-click run

**Which IDE do you have installed?** I can provide specific instructions!

