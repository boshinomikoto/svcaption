
#!/usr/bin/env bash

set -e

APP_NAME="svcap"

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo
echo "============================"
echo "       Go Installer"
echo "============================"
echo

if ! command -v go >/dev/null 2>&1; then
    echo "[ERROR] Go is not installed or not in PATH."
    exit 1
fi

echo "[1/3] Building ${APP_NAME}..."

go build -o "${APP_DIR}/${APP_NAME}" .

echo "[OK] Build completed."

if [[ "$SHELL" == */zsh ]]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [[ "$SHELL" == */bash ]]; then
    if [[ "$(uname)" == "Darwin" ]]; then
        SHELL_CONFIG="$HOME/.bash_profile"
    else
        SHELL_CONFIG="$HOME/.bashrc"
    fi
else
    SHELL_CONFIG="$HOME/.profile"
fi

echo "[2/3] Updating PATH..."

EXPORT_LINE="export PATH=\"${APP_DIR}:\$PATH\""

if ! grep -Fqx "$EXPORT_LINE" "$SHELL_CONFIG" 2>/dev/null; then
    echo "$EXPORT_LINE" >> "$SHELL_CONFIG"
    echo "[OK] Added to PATH."
else
    echo "[INFO] Directory already in PATH."
fi

echo
echo "============================"
echo "Installation completed!"
echo "============================"
echo
echo "Command: ${APP_NAME}"
echo "Directory: ${APP_DIR}"
echo
echo "Restart terminal or execute:"
echo "source ${SHELL_CONFIG}"
