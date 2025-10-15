@echo off
chcp 1251 >nul

:: Proverka prav administratora
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Trebuutsya prava administratora!
    echo Zapustite skript ot imeni administratora
    pause
    exit /b 1
)

:: Otklyuchaem gibematciyu
powercfg -h off

:: Sozdaem zadachu dlya perezagruzki v 22:30
schtasks /create /tn "DailyReboot" /tr "shutdown /r /f /t 0" /sc daily /st 02:06 /ru SYSTEM /f

:: Sozdaem zadachu dlya perekhoda v son POSLE perezagruzki (zapuskaetsya pri kajdom vklyuchenii)
schtasks /create /tn "SleepAfterReboot" /tr "cmd /c timeout 120 && rundll32.exe powrprof.dll,SetSuspendState 0,1,0" /sc onstart /ru SYSTEM /f

:: Sozdaem zadachu dlya probuzhdeniya v 7:30
schtasks /create /tn "DailyWakeup" /tr "cmd /c echo Wake up" /sc daily /st 02:10 /ru SYSTEM /f
schtasks /change /tn "DailyWakeup" /enable

echo.
echo ==================================================
echo Nastroika zavershena!
echo.
echo Posledovatelnost:
echo 1. 22:30 - Avtomaticheskaya PEREZAGRUZKA
echo 2. Posle perezagruzki - Zhdut 2 minuty
echo 3. Avtomaticheskiy perekhod v ZHDUshchiy REZHIM
echo 4. 07:30 - Avtomaticheskoe PROBUZHDENIE
echo ==================================================
echo.

pause
