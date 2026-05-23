@echo off
setlocal enabledelayedexpansion
title calebeos v1.0
color 0A

set "OS_NAME=calebeos"
set "VERSION=1.0"
set "USER=user"

call :boot
goto shell

:boot
cls
echo                  Version %VERSION% - Starting...
echo.
timeout /t 2 /nobreak >nul
cls
goto :eof

:shell
cls
echo ============================================
echo  %OS_NAME% v%VERSION%  ^|  User: %USER%
echo ============================================
echo  Type 'help' to see commands
echo ============================================
echo.

:prompt
set "CMD="
set /p "CMD= %USER%@%OS_NAME%> "

if /i "%CMD%"=="help"       goto cmd_help
if /i "%CMD%"=="user"       goto cmd_user
if /i "%CMD%"=="exit"       goto cmd_exit

set "CMD_BASE=%CMD:~0,3%"
if /i "%CMD_BASE%"=="run" goto cmd_run

if not "%CMD%"==""           echo  Unknown command: %CMD%. Type 'help'.
echo.
goto prompt

:cmd_help
echo.
echo  Available commands:
echo  ----------------------
echo  help           - Shows this list
echo  apps           - Lists applications
echo  calc           - Opens the calculator
echo  guess          - Number guessing game
echo  run [file]     - Runs a .bat app from calebeos
echo  info           - System information
echo  user           - Change user name
echo  clear          - Clears the screen
echo  exit           - Closes calebeos
echo.
goto prompt

:cmd_apps
echo.
echo  Installed applications:
echo  -----------------------
echo  [1] calc      - Calculator
echo  [2] guess     - Number Guessing Game
echo.
goto prompt

:cmd_run
set "RUN_ARG=!CMD:~4!"
if "%RUN_ARG%"=="" (
    echo.
    echo  Usage: run [file]
    echo  Example: run apps\myapp.bat
    echo.
    goto prompt
)
if not exist "%RUN_ARG%" (
    echo.
    echo  Error: file '%RUN_ARG%' not found.
    echo.
    goto prompt
)
echo.
echo  Running: %RUN_ARG%
echo.
call "%RUN_ARG%"
goto shell

:cmd_info
echo.
echo  System  : %OS_NAME%
echo  Version : %VERSION%
echo  User    : %USER%
echo  Shell   : calebeosSHELL
echo.
goto prompt

:cmd_clear
goto shell

:cmd_user
echo.
set /p "NOVO_USER= New user name: "
if not "%NOVO_USER%"=="" set "USER=%NOVO_USER%"
echo  User changed to: %USER%
echo.
goto prompt

:cmd_exit
cls
echo.
echo  Closing %OS_NAME%... See you, %USER%!
echo.
timeout /t 2 /nobreak >nul
exit
