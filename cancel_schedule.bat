@echo off
:: Proverka prav administratora
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Trebuutsya prava administratora!
    pause
    exit /b 1
)

echo Udalenie zadach...
schtasks /delete /tn "DailyReboot" /f 2>nul
schtasks /delete /tn "DailySleep" /f 2>nul  
schtasks /delete /tn "DailyWakeup" /f 2>nul
schtasks /delete /tn "AfterWakeup" /f 2>nul

echo Otklyuchaem gibematciyu...
powercfg -h off

echo Vse zadachi udalen!
echo Gibematciya otklyuchena!
pause
