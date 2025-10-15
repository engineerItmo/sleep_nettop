@echo off
echo Proverka sozdannykh zadach:
echo.
schtasks /query /tn "DailyReboot" 2>nul && echo ✓ DailyReboot - naidena
schtasks /query /tn "SleepAfterReboot" 2>nul && echo ✓ SleepAfterReboot - naidena
schtasks /query /tn "DailyWakeup" 2>nul && echo ✓ DailyWakeup - naidena
echo.
echo Vse zadachi sozdany!
pause
