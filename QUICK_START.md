# Quick Start Guide

## Step-by-Step Setup

### 1. Database Configuration
1. Make sure MySQL is installed and running
2. Open `src/main/resources/application.properties`
3. Update these lines with your MySQL credentials:
   ```
   spring.datasource.username=root
   spring.datasource.password=your_password
   ```

### 2. Start Backend
```bash
# In the project root directory
mvn spring-boot:run
```
Wait for: "Started StudentManagementSystemApplication"

### 3. Start Frontend
```bash
# Open a new terminal
cd frontend
npm install
npm start
```

### 4. Access Application
Open browser: http://localhost:3000

## First Time Setup Issues?

### If Maven build fails:
- Ensure Java 17+ is installed: `java -version`
- Ensure Maven is installed: `mvn -version`

### If npm install fails:
- Ensure Node.js is installed: `node -v`
- Try: `npm cache clean --force` then `npm install`

### If database connection fails:
- Check MySQL is running
- Verify database credentials
- Database will be created automatically if it doesn't exist

## Testing the Application

1. Click "Add New Student" button
2. Fill in all fields:
   - Student ID: STU001
   - Name: John Doe
   - Date of Birth: 2000-01-15
   - Blood Group: O+
   - Section: A
   - Join Date: 2024-01-01
3. Click "Add Student"
4. You should see the student in the list
5. Try editing and deleting

Enjoy! 🎉

