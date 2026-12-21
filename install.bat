@echo off
setlocal

set "APP_NAME=svcap"

set "APP_DIR=%~dp0"
set "APP_DIR=%APP_DIR:~0,-1%"

echo.
echo ============================
echo       Go Installer
echo ============================
echo.

where go >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Go is not installed or not in PATH.
    pause
    exit /b 1
)

echo [1/2] Building %APP_NAME%.exe...

go build -o "%APP_DIR%\%APP_NAME%.exe" .

if errorlevel 1 (
    echo [ERROR] Build failed.
    pause
    exit /b 1
)

echo [OK] Build completed.

echo [2/2] Updating user PATH...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$dir = '%APP_DIR%';" ^
 "$current = [Environment]::GetEnvironmentVariable('Path', 'User');" ^
 "$paths = @($current -split ';' | Where-Object { $_ });" ^
 "if (-not ($paths | Where-Object { $_.TrimEnd('\') -ieq $dir.TrimEnd('\') })) {" ^
 "  $newPath = (@($paths) + $dir) -join ';';" ^
 "  [Environment]::SetEnvironmentVariable('Path', $newPath, 'User');" ^
 "  Write-Host '[OK] Added to user PATH';" ^
 "} else {" ^
 "  Write-Host '[INFO] Already in PATH';" ^
 "}"

if errorlevel 1 (
    echo [ERROR] Failed to update PATH.
    pause
    exit /b 1
)

echo.
echo ============================
echo Installation completed!
echo ============================
echo.
echo Command: %APP_NAME%
echo Directory: %APP_DIR%
echo.
echo Restart your terminal to apply PATH changes.

pause
