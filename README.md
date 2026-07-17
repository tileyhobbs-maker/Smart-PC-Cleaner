# Smart PC Cleaner 🚀

A fast, automated Windows Batch script that leverages PowerShell architecture to calculate and purge temporary junk cache.

## 🛠️ Features
- **Deep Cache Cleaning**: Scans and completely clears out hidden Windows and user profile `%temp%` folders.
- **Live Counter**: Uses high-speed loops to keep an active tally of total files vaporized.
- **Advanced Math**: Integrates embedded PowerShell logic to track precise Megabyte storage gains without crashing on large drives.

## 💻 How to Run
1. Download `Filecleaner.bat`.
2. Double-click the file to execute it on your desktop.
3. Watch your junk files vanish!

## 📄 Source Code
If you want to inspect the script before downloading, you can read the entire transparent source code right here:

```cmd
@echo off
title Smart PC Cleaner
setlocal enabledelayedexpansion

echo =======================================
echo          SMART STORAGE CLEANER         
echo =======================================
echo.

for /f %%a in ('powershell -command "(Get-Volume -DriveLetter C).SizeRemaining"') do set "space_before=%%a"

echo [!] Press any key to begin searching and purging junk cache...
pause
echo.
echo Processing cleanup... Please wait...

set /a file_count=0
for /r "%temp%" %%f in (*.*) do (
    del /f /q "%%f" >nul 2>&1
    if not exist "%%f" set /a file_count+=1
)
for /r "C:\Windows\Temp" %%f in (*.*) do (
    del /f /q "%%f" >nul 2>&1
    if not exist "%%f" set /a file_count+=1
)

for /f %%a in ('powershell -command "(Get-Volume -DriveLetter C).SizeRemaining"') do set "space_after=%%a"
for /f %%a in ('powershell -command "[math]::round(([int64]%space_after% - [int64]%space_before%) / 1MB)"') do set "mb_gained=%%a"

cls
color 0A
echo =======================================
echo          CLEANUP COMPLETE!             
echo =======================================
echo.
echo Total Files Purged: %file_count% files
echo Storage Space Gained: %mb_gained% MB
echo.
echo =======================================
pause
```
