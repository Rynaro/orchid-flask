# Orchid Flask Theme Plugin

A Potions plugin for managing the Orchid Flask NeoVim colorscheme with customizable preferences.

## Description

This plugin integrates the beautiful Orchid Flask colorscheme into your Potions-managed NeoVim setup. It provides:

- Automatic theme installation via vim-plug
- Customizable theme options
- Persistent configuration that survives upgrades

## Requirements

- Potions v2.6.0 or later
- NeoVim with vim-plug installed
- Lua support in NeoVim

## Installation

### Via Potionfile (Recommended)

Add to your `~/.potions/Potionfile`:

```bash
plugin 'orchid-flask'
```

Then run:

```bash
potions plugin install
```

### Manual Installation

```bash
./plugins.sh install orchid-flask
```

After installation, run `:PlugInstall` in NeoVim to download the theme.

## Configuration

After installation, customize your theme in:

```
~/.potions/nvim/lua/theme/orchid-flask.lua
```

### Available Options

```lua
M.options = {
  transparent_background = false,  -- Enable transparent background
  italic_comments = true,          -- Italicize comments
  italic_keywords = false,         -- Italicize keywords
  bold_functions = true,           -- Bold function names
}
```

### Theme Variants

```lua
M.variant = "default"  -- Options: "default", "dark", "light" (if available)
```

### Custom Highlight Overrides

```lua
M.overrides = {
  Comment = { fg = "#7c7c7c", italic = true },
  -- Add more overrides as needed
}
```

## Usage

The theme is automatically applied when NeoVim starts. The configuration file provides a `setup()` function that:

1. Loads the theme with your options
2. Sets the colorscheme
3. Applies any custom highlight overrides

## Managing the Plugin

```bash
# Activate the theme
potions plugin activate orchid-flask

# Deactivate the theme
potions plugin deactivate orchid-flask

# Uninstall the plugin
potions plugin uninstall orchid-flask
```

## Theme Repository

- GitHub: https://github.com/Rynaro/alchemists-orchid.nvim

## Uninstallation

```bash
potions plugin uninstall orchid-flask
```

Note: User configurations at `~/.potions/nvim/lua/theme/orchid-flask.lua` are preserved. Remove manually if no longer needed.

## License

MIT

## Author

Rynaro (Henrique A. Lavezzo)
