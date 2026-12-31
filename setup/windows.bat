@echo off
setlocal EnableExtensions DisableDelayedExpansion

title Mario Madness - Dependency Installer
color 0A

REM ============================================================
REM Mario Madness - Windows Dependency Installer
REM ============================================================

REM Resolve repository root relative to this script.
cd /d "%~dp0.." || goto :directory_error

echo.
echo ============================================================
echo   Mario Madness - Windows Dependency Setup
echo ============================================================
echo.
echo Repository: %CD%
echo.

REM ============================================================
REM Prerequisite checks
REM ============================================================

where haxe >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Haxe was not found in PATH.
    exit /b 1
)

where haxelib >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Haxelib was not found in PATH.
    exit /b 1
)

where git >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git was not found in PATH.
    exit /b 1
)

echo [INFO] Haxe version:
haxe --version
if errorlevel 1 goto :failed

echo.
echo [INFO] Installing dependencies...
echo.

REM ============================================================
REM Standard Haxelib dependencies
REM ============================================================

call :install flixel 5.6.1
if errorlevel 1 goto :failed

call :install flixel-addons 3.2.2
if errorlevel 1 goto :failed

call :install flixel-tools 1.5.1
if errorlevel 1 goto :failed

call :install flixel-ui
if errorlevel 1 goto :failed

call :install hscript-iris 1.1.3
if errorlevel 1 goto :failed

call :install tjson 1.4.0
if errorlevel 1 goto :failed

call :install hxdiscord_rpc 1.2.4
if errorlevel 1 goto :failed

echo.
echo [INFO] Installing hxvlc without dependencies...
haxelib install hxvlc 2.0.1 --skip-dependencies --quiet
if errorlevel 1 goto :failed

call :install lime 8.1.2
if errorlevel 1 goto :failed

call :install openfl 9.3.3
if errorlevel 1 goto :failed

call :install hxcodec 2.6.1
if errorlevel 1 goto :failed

call :install hscript
if errorlevel 1 goto :failed

REM ============================================================
REM Git dependencies
REM ============================================================

call :install_git flxanimate https://github.com/Dot-Stuff/flxanimate 768740a56b26aa0c072720e0d1236b94afe68e3e
if errorlevel 1 goto :failed

call :install_git linc_luajit https://github.com/superpowers04/linc_luajit 1906c4a96f6bb6df66562b3f24c62f4c5bba14a7
if errorlevel 1 goto :failed

call :install_git funkin.vis https://github.com/FunkinCrew/funkVis 22b1ce089dd924f15cdc4632397ef3504d464e90
if errorlevel 1 goto :failed

call :install_git grig.audio https://gitlab.com/haxe-grig/grig.audio.git cbf91e2180fd2e374924fe74844086aab7891666
if errorlevel 1 goto :failed

call :install_git hscript-ex https://github.com/ianharrigan/hscript-ex
if errorlevel 1 goto :failed

call :install_git discord_rpc https://github.com/Aidan63/linc_discord-rpc
if errorlevel 1 goto :failed

call :install_git hxvm-luajit https://github.com/nebulazorua/hxvm-luajit
if errorlevel 1 goto :failed

call :install_git faxe https://github.com/uhrobots/faxe
if errorlevel 1 goto :failed

call :install_git polymod https://github.com/larsiusprime/polymod.git
if errorlevel 1 goto :failed

REM ============================================================
REM Select pinned versions
REM ============================================================

echo.
echo [INFO] Selecting pinned library versions...

call :select flixel 5.6.1
if errorlevel 1 goto :failed

call :select flixel-addons 3.2.2
if errorlevel 1 goto :failed

call :select flixel-tools 1.5.1
if errorlevel 1 goto :failed

call :select hscript-iris 1.1.3
if errorlevel 1 goto :failed

call :select tjson 1.4.0
if errorlevel 1 goto :failed

call :select hxdiscord_rpc 1.2.4
if errorlevel 1 goto :failed

call :select hxvlc 2.0.1
if errorlevel 1 goto :failed

call :select lime 8.1.2
if errorlevel 1 goto :failed

call :select openfl 9.3.3
if errorlevel 1 goto :failed

call :select hxcodec 2.6.1
if errorlevel 1 goto :failed

REM ============================================================
REM Verify installation
REM ============================================================

echo.
echo [INFO] Installed libraries:
haxelib list
if errorlevel 1 goto :failed

echo.
echo [INFO] Checking selected library paths...

haxelib path flixel
if errorlevel 1 goto :failed

haxelib path lime
if errorlevel 1 goto :failed

haxelib path openfl
if errorlevel 1 goto :failed

echo.
echo ============================================================
echo [SUCCESS] Dependency installation completed.
echo ============================================================
echo.

exit /b 0

REM ============================================================
REM Install standard library
REM ============================================================

:install
echo.
echo [INSTALL] %*
haxelib install %* --quiet
if errorlevel 1 (
    echo [ERROR] Installation failed: %*
    exit /b 1
)
exit /b 0

REM ============================================================
REM Install Git library
REM ============================================================

:install_git
echo.
echo [GIT] %1

haxelib git %*
if errorlevel 1 (
    echo [ERROR] Git dependency failed: %1
    exit /b 1
)
exit /b 0

REM ============================================================
REM Select library version
REM ============================================================

:select
echo [SELECT] %1 %2
haxelib set %1 %2
if errorlevel 1 (
    echo [ERROR] Could not select %1 %2
    exit /b 1
)
exit /b 0

REM ============================================================
REM Error handlers
REM ============================================================

:directory_error
echo [ERROR] Could not locate the repository root.
exit /b 1

:failed
echo.
echo ============================================================
echo [FAILED] Dependency setup was unsuccessful.
echo Check the errors above for details.
echo ============================================================
echo.
exit /b 1
