# Troubleshooting: "Failed to Create Student" Error

## Common Causes and Solutions

### 1. Check Backend Console Logs

**Look at the terminal where you ran `mvn spring-boot:run` or `RUN.bat`**

You should see error messages that tell you exactly what's wrong:
- Database connection errors
- Validation errors
- SQL errors

---

### 2. Database Connection Issues

**Symptoms:**
- Error mentions "Connection refused" or "Access denied"
- Error about "Communications link failure"

**Solution:**
1. Make sure MySQL is running
2. Check `application.properties` - verify username and password
3. Test connection:
   ```sql
   mysql -u root -p
   ```

---

### 3. Student ID Already Exists

**Symptoms:**
- Error: "Student with ID XXX already exists"

**Solution:**
- Use a different Student ID
- Or delete the existing student first

---

### 4. Date Format Issues

**Symptoms:**
- Error about date parsing
- Dates not being sent correctly

**Solution:**
- Make sure you're selecting dates from the date picker
- Don't type dates manually

---

### 5. Validation Errors

**Symptoms:**
- Error about required fields
- Error about marks range

**Solution:**
- Fill all required fields (marked with *)
- Marks must be between 0-100 if provided
- Check the error message for specific field issues

---

### 6. Check Browser Console

**Steps:**
1. Open browser (F12 or Right-click → Inspect)
2. Go to **Console** tab
3. Try to add a student
4. Look for red error messages
5. Check the **Network** tab for API calls

**What to look for:**
- 400 Bad Request = Validation error
- 500 Internal Server Error = Server error
- Connection refused = Backend not running

---

### 7. Check Backend is Running

**Verify:**
- Backend terminal shows: `Started StudentManagementSystemApplication`
- Test: Open http://localhost:8080/api/students in browser
- Should show: `[]` (empty array) or list of students

---

### 8. CORS Issues

**Symptoms:**
- Error about CORS policy
- "No 'Access-Control-Allow-Origin' header"

**Solution:**
- Already configured in `StudentController.java`
- Make sure backend is running on port 8080
- Make sure frontend is running on port 3000

---

## Quick Debug Steps

1. **Open Browser Console (F12)**
2. **Try to add a student**
3. **Check Console tab** - Look for errors
4. **Check Network tab** - Click on the failed request
   - Look at **Response** tab for error message
   - Look at **Payload** tab to see what data was sent
5. **Check Backend Terminal** - Look for error messages

---

## Most Common Issue: Database Password

**Check:** `src/main/resources/application.properties`

Line 7 should have your actual MySQL password:
```properties
spring.datasource.password=your_actual_password
```

**Not:** `root` (unless that's actually your password)

---

## Still Not Working?

**Share these details:**
1. Error message from browser console
2. Error message from backend terminal
3. What data you're trying to submit
4. Screenshot of the error (if possible)

