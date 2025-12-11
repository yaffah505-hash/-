# הוראות להעלאת קבצים ל-GitHub
# Instructions for Uploading Files to GitHub

## שלב 1: התקנת Git
## Step 1: Install Git

1. הורד Git מ: https://git-scm.com/download/win
   Download Git from: https://git-scm.com/download/win

2. התקן את Git עם ההגדרות המומלצות
   Install Git with recommended settings

3. הפעל מחדש את PowerShell או Cursor
   Restart PowerShell or Cursor

## שלב 2: הרצת הסקריפט
## Step 2: Run the Script

לאחר התקנת Git, הרץ את הפקודה הבאה:
After installing Git, run the following command:

```powershell
powershell -ExecutionPolicy Bypass -File upload_to_github.ps1
```

## שלב 3: הזנת פרטי GitHub
## Step 3: Enter GitHub Credentials

כאשר תתבקש, הזן:
When prompted, enter:

- **Username**: שם המשתמש שלך ב-GitHub
- **Password**: השתמש ב-Personal Access Token (לא הסיסמה הרגילה)
  Use Personal Access Token (not your regular password)

### יצירת Personal Access Token:
### Creating Personal Access Token:

1. לך ל: https://github.com/settings/tokens
   Go to: https://github.com/settings/tokens

2. לחץ על "Generate new token" > "Generate new token (classic)"
   Click "Generate new token" > "Generate new token (classic)"

3. תן שם ל-token (למשל: "Upload Project")
   Give the token a name (e.g., "Upload Project")

4. בחר הרשאות: `repo` (כל התת-הרשאות)
   Select permissions: `repo` (all sub-permissions)

5. לחץ על "Generate token"
   Click "Generate token"

6. העתק את ה-token והשתמש בו כסיסמה
   Copy the token and use it as password

## חלופה: שימוש ב-GitHub Desktop
## Alternative: Using GitHub Desktop

אם אתה מעדיף ממשק גרפי:
If you prefer a graphical interface:

1. הורד GitHub Desktop מ: https://desktop.github.com/
   Download GitHub Desktop from: https://desktop.github.com/

2. התחבר לחשבון GitHub שלך
   Sign in to your GitHub account

3. לחץ על "File" > "Add Local Repository"
   Click "File" > "Add Local Repository"

4. בחר את התיקייה: `C:\Users\יפה חיררי\Downloads\פרויקט`
   Select the folder: `C:\Users\יפה חיררי\Downloads\פרויקט`

5. לחץ על "Publish repository"
   Click "Publish repository"

6. בחר את המאגר: `yaffah505-hash/-`
   Select the repository: `yaffah505-hash/-`

## חלופה: פקודות Git ידניות
## Alternative: Manual Git Commands

אם אתה מעדיף להריץ את הפקודות ידנית:
If you prefer to run commands manually:

```powershell
# Initialize Git repository
git init

# Add all files
git add .

# Create commit
git commit -m "Initial commit: Add project files"

# Add remote repository
git remote add origin https://github.com/yaffah505-hash/-.git

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main
```

---

**הערה**: הקבצים בפרויקט:
**Note**: Files in project:
- git_github_explained.html
- index.html
- israeli_stocks_tracker.html
- ml_visualization.html
- protein_folding_visualization.html

