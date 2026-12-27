# Personal dotfiles

Portable configuration files managed with GNU Stow. Company-specific configuration,
credentials, caches, and machine-specific state are intentionally excluded.

## Install

From this directory, install individual packages with:

```sh
stow --target="$HOME" codex ghostty nvim tmux opencode
```

Review configs before stowing on a new machine; some settings may depend on locally
installed applications or fonts.

## OpenCode

The current OpenCode setup is company-specific and is not included. The tracked
OpenCode config is a clean, portable starting point.
