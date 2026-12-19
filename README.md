# Polyglot Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for [Polyglot](https://polyglotstudio.app/) — the AI-assisted localization studio and compiler for ICU MessageFormat v2 and Project Fluent.

## Packages

| Package | Type | Name | Installs | Platforms |
| --- | --- | --- | --- | --- |
| **Polyglot Desktop (GUI)** | Cask | `polyglot` | `Polyglot.app` | macOS 12+ (Apple Silicon) |
| **Polyglot CLI** | Formula | `polyglot-cli` | `polyglot` binary | macOS (Apple Silicon), Linux (`x86_64`) |

> **Why is the CLI named `polyglot-cli`?**
> `homebrew/core` already has an unrelated `polyglot` formula (a chess protocol adapter), and Homebrew always prioritizes `homebrew/core` for unqualified formula names. Using `polyglot` for the desktop Cask and `polyglot-cli` for the CLI Formula keeps the GUI and CLI unambiguous and prevents collisions after running `brew tap polyglot-app/tap`.

## Installation

### Desktop App (GUI)

```bash
brew install --cask polyglot-app/tap/polyglot
```

### CLI

```bash
brew install polyglot-app/tap/polyglot-cli
```

### Tap once, install both

```bash
brew tap polyglot-app/tap
brew install --cask polyglot
brew install polyglot-cli
```

Verify the CLI installation:

```bash
polyglot --version
```

## Upgrading

```bash
brew update
brew upgrade --cask polyglot
brew upgrade polyglot-cli
```

## Uninstalling

```bash
# Remove the CLI
brew uninstall polyglot-cli

# Remove the Desktop App
brew uninstall --cask polyglot

# Remove the Desktop App and its local application data/caches
brew uninstall --cask --zap polyglot
```

## Links

- [Website](https://polyglotstudio.app/)
- [Documentation](https://polyglotstudio.app/docs)
- [Source Repository](https://github.com/polyglot-app/polyglot)
