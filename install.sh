#!/bin/bash
set -e

REPO="dasfletchi/codex-model-toggle"
SCRIPT_URL="https://raw.githubusercontent.com/$REPO/main/codex-model-toggle"
INSTALL_DIR="$HOME/.local/bin"

# Create install directory if it doesn't exist
mkdir -p "$INSTALL_DIR"

# Download the script
echo "Downloading codex-model-toggle from $SCRIPT_URL..."
curl -sSL "$SCRIPT_URL" -o "$INSTALL_DIR/codex-model-toggle"

# Make executable
chmod +x "$INSTALL_DIR/codex-model-toggle"

# Add to PATH if not already present
if ! grep -q "\$HOME/.local/bin" "$HOME/.bashrc" 2>/dev/null; then
    echo "Adding $INSTALL_DIR to your PATH in ~/.bashrc..."
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
    source "$HOME/.bashrc"
fi

echo ""
echo "Installation complete!"
echo ""
echo "Test it with: codex-model-toggle"
echo "Switch models with: codex-model-toggle a  (gpt-5.6-terra)"
echo "                 codex-model-toggle b  (gpt-oss:20b)"
echo "                 codex-model-toggle t  (toggle)"
