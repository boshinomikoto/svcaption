@echo off
setlocal

set "APP_NAME=mytool"

set "APP_DIR=%~dp0"

echo.
echo ============================
echo       Go Uninstaller
echo ============================
echo.

echo [1/2] Removing executable...

if exist "%APP_DIR%%APP_NAME%.exe" (
    del "%APP_DIR%%APP_NAME%.exe"
    echo [OK] Executable removed.
) else (
    echo [INFO] Executable not found.
)

echo [2/2] Updating user PATH...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$dir = $env:APP_DIR.TrimEnd('\','/');" ^
 "$current = [Environment]::GetEnvironmentVariable('Path', 'User');" ^
 "$paths = @($current -split ';' | Where-Object { $_ });" ^
 "$newPaths = @($paths | Where-Object { $_.Trim().TrimEnd('\','/') -ine $dir });" ^
 "if ($newPaths.Count -ne $paths.Count) {" ^
 "  [Environment]::SetEnvironmentVariable('Path', ($newPaths -join ';'), 'User');" ^
 "  Write-Host '[OK] Removed from user PATH';" ^
 "} else {" ^
 "  Write-Host '[INFO] Directory not found in PATH';" ^
 "}"

if errorlevel 1 (
    echo [ERROR] Failed to update PATH.
    pause
    exit /b 1
)

echo.
echo ============================
echo Uninstallation completed!
echo ============================
echo.
echo Restart your terminal.

pause
