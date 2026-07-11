# Codex Model Toggle

A simple CLI tool to switch between model configurations in [Codex Desktop](https://github.com/ilysenko/codex-desktop-linux).

## Features

- Toggle between **gpt-5.6-terra** (with xhigh reasoning) and **gpt-oss:20b** (with ollama-launch provider)
- Preserves all other settings in your `config.toml`
- Zero dependencies - pure bash

## Installation

**One-liner:**

```bash
curl -sSL https://raw.githubusercontent.com/dasfletchi/codex-model-toggle/main/install.sh | bash
```

This will:
1. Download the script to `~/.local/bin/codex-model-toggle`
2. Make it executable
3. Add `~/.local/bin` to your PATH (if not already present)

## Usage

```bash
# Switch to gpt-5.6-terra
codex-model-toggle a

# Switch to gpt-oss:20b
codex-model-toggle b

# Toggle between configurations
codex-model-toggle t

# Show help
codex-model-toggle
```

## Manual Installation

If you prefer to install manually:

```bash
# Download the script
curl -sSL https://raw.githubusercontent.com/dasfletchi/codex-model-toggle/main/codex-model-toggle -o ~/.local/bin/codex-model-toggle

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

## Configurations

### Configuration A (gpt-5.6-terra)
```toml
model = "gpt-5.6-terra"
model_reasoning_effort = "xhigh"
```

### Configuration B (gpt-oss:20b)
```toml
model = "gpt-oss:20b"
model_provider = "ollama-launch"
model_catalog_json = "/home/fletchi/.codex/model.json"
```

## Compatibility

Tested with [codex-desktop-linux](https://github.com/ilysenko/codex-desktop-linux).

## License

MIT
