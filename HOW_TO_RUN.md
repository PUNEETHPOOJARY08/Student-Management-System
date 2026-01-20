# How to Run Student Management System

## Prerequisites Check

Before starting, make sure you have installed:
- ✅ **Java JDK 17 or higher** - Check: `java -version`
- ✅ **Maven** - Check: `mvn -version`
- ✅ **Node.js 14+ and npm** - Check: `node -v` and `npm -v`
- ✅ **MySQL Server** - Make sure MySQL is installed and running

---

## Step 1: Database Setup

### Option A: Using MySQL Command Line
1. Open MySQL command line or MySQL Workbench
2. Create database (optional - it will be created automatically):
   ```sql
   CREATE DATABASE student_management;
   ```

### Option B: Using MySQL Workbench
1. Open MySQL Workbench
2. Connect to your MySQL server
3. Create a new database named `student_management` (or it will be auto-created)

### Configure Database Credentials
1. Open file: `src/main/resources/application.properties`
2. Update these lines with your MySQL credentials:
   ```properties
   spring.datasource.username=root
   spring.datasource.password=your_mysql_password
   ```
   Replace `your_mysql_password` with your actual MySQL root password.

---

## Step 2: Start Backend (Spring Boot)

### Method 1: Using Maven Command Line
1. Open terminal/command prompt in the project root directory
2. Run:
   ```bash
   mvn spring-boot:run
   ```
3. Wait for the message: `Started StudentManagementSystemApplication`
4. Backend will run on: **http://localhost:8080**

### Method 2: Using IDE (IntelliJ IDEA / Eclipse)
1. Open the project in your IDE
2. Navigate to: `src/main/java/com/studentmanagement/StudentManagementSystemApplication.java`
3. Right-click on the file → Run 'StudentManagementSystemApplication'
4. Wait for the application to start

### Method 3: Build and Run JAR
```bash
mvn clean package
java -jar target/student-management-system-1.0.0.jar
```

**✅ Backend is running when you see:**
```
Started StudentManagementSystemApplication in X.XXX seconds
```

---

## Step 3: Start Frontend (React)

1. **Open a NEW terminal/command prompt** (keep backend running in the first terminal)

2. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

3. **Install dependencies** (only needed first time):
   ```bash
   npm install
   ```
   This may take 2-5 minutes.

4. **Start React development server:**
   ```bash
   npm start
   ```

5. **Browser will automatically open** at: **http://localhost:3000**
   - If it doesn't open automatically, manually go to: http://localhost:3000

**✅ Frontend is running when you see:**
```
Compiled successfully!
You can now view student-management-frontend in the browser.
```

---

## Step 4: Access the Application

1. Open your web browser
2. Go to: **http://localhost:3000**
3. You should see the Student Management System interface

---

## Quick Test

1. Click **"+ Add New Student"** button
2. Fill in the form:
   - Student ID: `STU001`
   - Name: `John Doe`
   - Date of Birth: Select any date
   - Blood Group: `O+`
   - Section: `A`
   - Join Date: Select any date
   - Marks (Optional): Enter some marks
3. Click **"Add Student"**
4. You should see the student in the list!

---

## Troubleshooting

### Backend Issues

**Problem: Port 8080 already in use**
- Solution: Change port in `application.properties`:
  ```properties
  server.port=8081
  ```
- Then update frontend API URL in `frontend/src/services/api.js`:
  ```javascript
  const API_BASE_URL = 'http://localhost:8081/api/students';
  ```

**Problem: Database connection failed**
- Check MySQL is running: `mysql -u root -p`
- Verify credentials in `application.properties`
- Check database exists or let it auto-create

**Problem: Maven build fails**
- Ensure Java 17+ is installed: `java -version`
- Ensure Maven is installed: `mvn -version`
- Try: `mvn clean install`

### Frontend Issues

**Problem: Port 3000 already in use**
- React will ask to use another port (like 3001)
- Type `Y` to confirm, or:
- Stop other React apps running on port 3000

**Problem: npm install fails**
- Try: `npm cache clean --force`
- Then: `npm install` again
- Or delete `node_modules` folder and `package-lock.json`, then `npm install`

**Problem: Cannot connect to backend**
- Ensure backend is running on port 8080
- Check browser console for errors
- Verify API URL in `frontend/src/services/api.js`

**Problem: CORS errors**
- Backend already has CORS enabled for `http://localhost:3000`
- If using different port, update `@CrossOrigin` in `StudentController.java`

---

## Running Both Services

You need **TWO terminals** running simultaneously:

**Terminal 1 (Backend):**
```bash
mvn spring-boot:run
```

**Terminal 2 (Frontend):**
```bash
cd frontend
npm start
```

**Keep both terminals open!** Closing either one will stop that service.

---

## Stopping the Application

- **Backend**: Press `Ctrl + C` in the backend terminal
- **Frontend**: Press `Ctrl + C` in the frontend terminal

---

## Next Steps

- ✅ Add students with marks
- ✅ Edit student information
- ✅ View student list with marks and percentages
- ✅ Delete students
- ✅ All data is saved in MySQL database

Enjoy using the Student Management System! 🎓

