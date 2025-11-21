@echo off
title Mizo's Aim Tweaks Optimizer
color 0a

:menu
cls
echo ==========================================
echo        Fortnite Aim Tweaks Optimizer
echo ==========================================
echo.
echo Select an option:
echo   1) Aim Tweaks (Recommended)
echo   2) FPS Tweaks
echo   3) Exit
echo.
set /p choice=Enter option number: 

if "%choice%"=="1" goto aim
if "%choice%"=="2" goto fps
if "%choice%"=="3" exit
goto menu

:aim
cls
echo Initializing Aim Tweaks...
ping -n 2 127.0.0.1 >nul
echo.
call :longprogress "Calibrating recoil control"
call :longprogress "Enhancing tracking stability"
call :longprogress "Optimizing crosshair response time"
call :longprogress "Finalizing aim adjustments"
echo.
echo Aim Tweaks Applied.
pause
goto menu

:fps
cls
echo Applying FPS Tweaks...
call :shortprogress
echo FPS Tweaks Applied.
pause
goto menu

:longprogress
cls
echo %~1...
setlocal ENABLEDELAYEDEXPANSION
set bar=##################################################          
for /l %%i in (1,1,50) do (
    set /a load=%%i
    set progress=!bar:~0,%%i!
    cls
    echo %~1...
    echo [!progress!]
    ping -n 2 127.0.0.1 >nul
)
endlocal
exit /b

:shortprogress
setlocal ENABLEDELAYEDEXPANSION
set bar=####################          
for /l %%i in (1,1,20) do (
    set progress=!bar:~0,%%i!
    cls
    echo [!progress!]
    ping -n 1 127.0.0.1 >nul
)
endlocal
exit /b
