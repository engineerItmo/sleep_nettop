@echo off
echo Proverka ustroistv dlya probuzhdeniya:
powercfg -devicequery wake_armed
echo.
echo Esli spisok pustoy, zapustite:
echo powercfg -deviceenablewake "Microsoft USB IntelliMouse Optical"
echo powercfg -deviceenablewake "Standard 101/102-Key or Microsoft Natural PS/2 Keyboard"
pause
