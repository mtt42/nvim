# 💤 Personal LazyVim Configuration

My personal Neovim configuration based on [LazyVim](https://github.com/LazyVim/LazyVim).

## 🚀 Initial Setup

### Prerequisites
- Neovim >= 0.9.0 (preferably latest stable)
- Git
- A Nerd Font (optional but recommended)
- [stylua](https://github.com/JohnnyMorganz/StyLua) for Lua formatting

### Installation

1. **Backup existing config** (if any):
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   mv ~/.local/share/nvim ~/.local/share/nvim.bak
   ```

2. **Clone this configuration**:
   ```bash
   git clone https://github.com/aheise/nvim-config ~/.config/nvim
   ```

3. **Launch Neovim**:
   ```bash
   nvim
   ```
   LazyVim will automatically install plugins on first launch.

4. **Verify setup**:
   ```vim
   :checkhealth
   ```

## 📁 Structure

- `lua/config/` - Core LazyVim configuration overrides
- `lua/plugins/` - Custom plugin specifications
- `lua/user/` - Personal customizations and LSP configs
- `schemas/` - JSON schemas for various file types

## 🔧 Customization

This config extends LazyVim with personal preferences:
- Auto-formatting disabled by default
- Custom text width and colorcolumn settings
- Additional plugins for database work, AI assistance, and more

See [AGENTS.md](AGENTS.md) for detailed coding guidelines.
