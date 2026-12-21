
#!/usr/bin/env bash

set -e

APP_NAME="svcap"

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo
echo "============================"
echo "      Go Uninstaller"
echo "============================"
echo

echo "[1/2] Removing executable..."

if [[ -f "${APP_DIR}/${APP_NAME}" ]]; then
    rm "${APP_DIR}/${APP_NAME}"
    echo "[OK] Executable removed."
else
    echo "[INFO] Executable not found."
fi

echo "[2/2] Updating PATH..."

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

EXPORT_LINE="export PATH=\"${APP_DIR}:\$PATH\""

if [[ -f "$SHELL_CONFIG" ]] && grep -Fqx "$EXPORT_LINE" "$SHELL_CONFIG"; then
    TEMP_FILE="$(mktemp)"

    grep -Fvx "$EXPORT_LINE" "$SHELL_CONFIG" > "$TEMP_FILE"
    cat "$TEMP_FILE" > "$SHELL_CONFIG"

    rm "$TEMP_FILE"

    echo "[OK] Removed from PATH."
else
    echo "[INFO] Directory not found in PATH."
fi

echo
echo "============================"
echo "Uninstallation completed!"
echo "============================"
echo
echo "Restart terminal or execute:"
echo "source ${SHELL_CONFIG}"
