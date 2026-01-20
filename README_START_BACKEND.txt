═══════════════════════════════════════════════════════════
  HOW TO START BACKEND - READ THIS FIRST!
═══════════════════════════════════════════════════════════

STEP 1: DIAGNOSE THE PROBLEM
─────────────────────────────
Double-click: DIAGNOSE.bat
This will check everything and tell you what's wrong.


STEP 2: CHECK MYSQL PASSWORD
─────────────────────────────
Double-click: CHECK_MYSQL_PASSWORD.bat
This will test if your MySQL password is correct.


STEP 3: FIX AND START
──────────────────────
Double-click: FIX_AND_START.bat
This will try to start the backend with fixes.


═══════════════════════════════════════════════════════════
  IF STILL NOT WORKING:
═══════════════════════════════════════════════════════════

1. Run DIAGNOSE.bat
2. Copy the error messages you see
3. Share them with me
4. I'll help you fix it!


═══════════════════════════════════════════════════════════
  MOST COMMON ISSUE:
═══════════════════════════════════════════════════════════

MySQL Password is Wrong!

Fix:
1. Open: src\main\resources\application.properties
2. Change line 7: password=root
   To your actual MySQL password
3. Save file
4. Try FIX_AND_START.bat again


═══════════════════════════════════════════════════════════

