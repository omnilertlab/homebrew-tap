# OmniLertLab Homebrew tap

[![Formula test](https://github.com/omnilertlab/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/omnilertlab/homebrew-tap/actions/workflows/tests.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Homebrew formulae for [OmniLertLab](https://omnilert.tech) command-line tools. Works on macOS and Linux (Linuxbrew).

## Install

```bash
brew tap omnilertlab/tap
brew install mcp-doctor
mcp-doctor            # scan the MCP configs on this machine
```

Update with `brew upgrade mcp-doctor`; remove with `brew uninstall mcp-doctor && brew untap omnilertlab/tap`.

> Want the newest release the moment it ships? `npx @omnilertlab/mcp-doctor`
> always runs the latest npm version; the formula is bumped after each release
> passes the tap's install test.

## Formulae

| Formula | What it does | Links |
|---|---|---|
| **mcp-doctor** | Local security scanner for MCP configs in Claude, Cursor, VS Code and Windsurf — leaked secrets, dangerous tools, tool-poisoning signals and schema drift, scored 0–100. Nothing is uploaded. | [repo](https://github.com/omnilertlab/mcp-doctor) · [site](https://mcp-doctor.omnilert.tech) |

## Problems?

Install or formula issues: [open an issue here](https://github.com/omnilertlab/homebrew-tap/issues).
Scanner bugs or false positives: [mcp-doctor issues](https://github.com/omnilertlab/mcp-doctor/issues).
Security reports: see [SECURITY.md](SECURITY.md).
