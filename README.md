# homebrew-tap

Official [Homebrew](https://brew.sh/) tap for open-source CLI tools by [@eemirhanzeyrek](https://github.com/eemirhanzeyrek).

All formulae in this tap are automatically updated via GitHub Actions whenever a new release is published.

---

## Available Formulae

| Formula | Description | Install Command | Repository |
| :--- | :--- | :--- | :--- |
| **`packtra`** | Lightweight, rootless Rust TUI for monitoring live per-process network traffic | `brew install eemirhanzeyrek/tap/packtra` | [eemirhanzeyrek/packtra](https://github.com/eemirhanzeyrek/packtra) |
| **`portonf`** | Cross-platform Rust TUI & CLI to inspect active ports, detect developer projects, and safely stop processes | `brew install eemirhanzeyrek/tap/portonf` | [eemirhanzeyrek/portonf](https://github.com/eemirhanzeyrek/portonf) |
| **`untag`** | Fast, zero-dependency metadata stripper for JPEG, PNG, WebP, PDF, Office docs, and OS attributes (TUI + CLI) | `brew install eemirhanzeyrek/tap/untag` | [eemirhanzeyrek/untag](https://github.com/eemirhanzeyrek/untag) |
| **`zedev-skill`** | Cross-agent skill & pre-flight App Store, Google Play, and Web audit CLI for Codex, Claude Code, Antigravity & Copilot | `brew install eemirhanzeyrek/tap/zedev-skill` | [eemirhanzeyrek/zedev-skill](https://github.com/eemirhanzeyrek/zedev-skill) |

*(New tools will be added to this table as they are published.)*

---

## Installation

### Option 1: Direct Install (Single Command)

```bash
brew install eemirhanzeyrek/tap/<formula>

# Example:
brew install eemirhanzeyrek/tap/untag
```

### Option 2: Tap First, Then Install

```bash
brew tap eemirhanzeyrek/tap
brew install untag
```

---

## Updating & Upgrading

To fetch the latest formula definitions and upgrade installed tools to their newest release:

```bash
# Update Homebrew and this tap
brew update

# Upgrade a specific tool
brew upgrade untag

# Or upgrade all installed Homebrew packages
brew upgrade
```

To verify your installed version:

```bash
untag --version
```

---

## Uninstalling

Remove a specific tool:

```bash
brew uninstall untag
```

Remove the entire tap (optional):

```bash
brew untap eemirhanzeyrek/tap
```

---

## Supported Platforms

| Platform | Architectures |
| :--- | :--- |
| **macOS** | Apple Silicon (`arm64`), Intel (`amd64`) |
| **Linux** | `amd64`, `arm64` |

*(For Windows binaries, download `.zip` archives directly from each project's GitHub Releases page.)*

---

## Repository Structure

```text
homebrew-tap/
├── Formula/
│   ├── packtra.rb      # Auto-updated on every packtra v* release
│   ├── portonf.rb      # Auto-updated on every portonf v* release
│   ├── untag.rb        # Auto-updated on every untag v* release
│   └── zedev-skill.rb  # Auto-updated on every zedev-skill v* release
└── README.md           # Documentation & formula catalog
```

---

## Issues & Feedback

For bug reports or feature requests, please open an issue directly in the corresponding project repository listed in the **Available Formulae** table above.

## Author

[@eemirhanzeyrek](https://github.com/eemirhanzeyrek)
