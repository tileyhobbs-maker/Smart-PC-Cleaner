@echo off
title Smart PC Cleaner
setlocal enabledelayedexpansion

echo =======================================
echo          SMART STORAGE CLEANER         
echo =======================================
echo.

:: STEP 1: Get free space BEFORE cleaning using PowerShell
for /f %%a in ('powershell -command "(Get-Volume -DriveLetter C).SizeRemaining"') do set "space_before=%%a"

echo [!] Press any key to begin searching and purging junk cache...
pause
echo.
echo Processing cleanup... Please wait...

:: STEP 2: Count and delete files
set /a file_count=0
for /r "%temp%" %%f in (*.*) do (
    del /f /q "%%f" >nul 2>&1
    if not exist "%%f" set /a file_count+=1
)
for /r "C:\Windows\Temp" %%f in (*.*) do (
    del /f /q "%%f" >nul 2>&1
    if not exist "%%f" set /a file_count+=1
)

:: STEP 3: Get free space AFTER cleaning using PowerShell
for /f %%a in ('powershell -command "(Get-Volume -DriveLetter C).SizeRemaining"') do set "space_after=%%a"

:: STEP 4: Calculate space gained using PowerShell math
for /f %%a in ('powershell -command "[math]::round(([int64]%space_after% - [int64]%space_before%) / 1MB)"') do set "mb_gained=%%a"

:: STEP 5: Show the final results
cls
color 0A
echo =======================================
echo          CLEANUP COMPLETE!             
echo =======================================
echo.
echo [1] Total Files Purged: %file_count% files
echo [2] Storage Space Gained: %mb_gained% MB
echo.
echo =======================================
pause
