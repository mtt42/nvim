# AGENTS.md - Neovim Configuration Guidelines

## Build/Lint/Test Commands
- **Format Lua code**: `stylua .` (uses stylua.toml config: 2 spaces, 120 columns)
- **No automated tests**: This is a personal Neovim configuration
- **Check config**: Launch `nvim` and use `:checkhealth` to verify setup

## Code Style Guidelines
- **Language**: Lua for all configuration files
- **Indentation**: 2 spaces (defined in stylua.toml)
- **Line width**: 120 characters max, text width 80 with colorcolumn at 72,80
- **File structure**: `lua/config/` for core config, `lua/plugins/` for plugin specs, `lua/user/` for custom code
- **Plugin format**: Return table from plugin files, use lazy.nvim spec format
- **Imports**: Use `require()` for modules, avoid global variables
- **Naming**: snake_case for variables, kebab-case for file names
- **Comments**: Minimal comments, prefer self-documenting code
- **Error handling**: Use pcall() for risky operations, vim.notify() for user messages
- **Keymaps**: Use descriptive `desc` field, prefer `vim.keymap.set()` over vim.api
- **Options**: Set via `vim.opt`, `vim.o`, or `vim.g` as appropriate

## LazyVim Framework
- Based on LazyVim distribution with custom overrides
- Plugin lazy-loading disabled by default (lazy = false)
- Use LazyVim conventions for plugin configuration
- Extend rather than replace LazyVim defaults when possible
