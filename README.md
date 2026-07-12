# Codex Model Toggle

A simple CLI tool to switch between model configurations in [Codex Desktop](https://github.com/ilysenko/codex-desktop-linux). Supports both built-in and custom model profiles.

## Features

- Toggle between **gpt-5.6-terra** (with xhigh reasoning) and **gpt-oss:20b** (with ollama-launch provider)
- Add **custom model profiles** easily
- Preserves all other settings in your `config.toml`
- Zero dependencies - pure bash

## Installation

**One-liner:**

```bash
curl -sSL https://raw.githubusercontent.com/DasFletchi/codex-model-toggle/main/install.sh | bash
```

This will:
1. Download the script to `~/.local/bin/codex-model-toggle`
2. Make it executable
3. Add `~/.local/bin` to your PATH (if not already present)

## Usage

### Switch between built-in profiles
```bash
# Switch to gpt-5.6-terra
codex-model-toggle a

# Switch to gpt-oss:20b
codex-model-toggle b

# Toggle between built-in profiles
codex-model-toggle t
```

### Add custom profiles
```bash
# Method 1: Add with inline configuration
codex-model-toggle --add mymodel 'model = "my-custom-model"\nmodel_provider = "my-provider"'

# Method 2: Create profile file directly
mkdir -p ~/.config/codex-model-toggle
cat > ~/.config/codex-model-toggle/mymodel << 'EOF'
model = "my-custom-model"
model_provider = "my-provider"
model_catalog_json = "/path/to/model.json"
EOF
```

### Use custom profiles
```bash
# Switch to your custom profile
codex-model-toggle mymodel

# List all available profiles (builtin + custom)
codex-model-toggle --list
```

### Show help
```bash
codex-model-toggle --help
```

## Manual Installation

If you prefer to install manually:

```bash
# Download the script
curl -sSL https://raw.githubusercontent.com/DasFletchi/codex-model-toggle/main/codex-model-toggle -o ~/.local/bin/codex-model-toggle

# Make executable
chmod +x ~/.local/bin/codex-model-toggle

# Ensure ~/.local/bin is in your PATH
export PATH="$HOME/.local/bin:$PATH"
```

## Configuration

The script modifies `~/.codex/config.toml` by default. You can override this by setting the `CODEX_CONFIG` environment variable:

```bash
CODEX_CONFIG=/path/to/your/config.toml codex-model-toggle a
```

Custom profiles are stored in `~/.config/codex-model-toggle/` - each file is a profile, with the filename being the profile name.

## Built-in Configurations

### Profile: a (gpt-5.6-terra)
```toml
model = "gpt-5.6-terra"
model_reasoning_effort = "xhigh"
```

### Profile: b (gpt-oss:20b)
```toml
model = "gpt-oss:20b"
model_provider = "ollama-launch"
model_catalog_json = "/home/fletchi/.codex/model.json"
```

## Compatibility

Tested with [codex-desktop-linux](https://github.com/ilysenko/codex-desktop-linux).

## License

MIT
