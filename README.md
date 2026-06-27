# Printago Homebrew tap

Homebrew tap for the [Printago CLI](https://docs.printago.io/docs/api/cli) — a command-line client for the [Printago](https://printago.io) 3D print management API.

## Install

```bash
brew install printago/tap/printago
```

Then authenticate and go:

```bash
printago auth login
printago printers list
```

Prefer npm? `npm install -g @printago/cli`. On Windows: `irm https://printago.io/cli-install.ps1 | iex`.

## Updating

```bash
brew update && brew upgrade printago
```
