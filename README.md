# Orchid Flask Theme Plugin

A Potions plugin for managing the alchemists-orchid NeoVim colorscheme with customizable preferences.

## Description

This plugin integrates the beautiful alchemists-orchid colorscheme into your Potions-managed NeoVim setup. The plugin is named `orchid-flask` and provides:

- Automatic theme installation via vim-plug
- Customizable theme options
- Persistent configuration that survives upgrades

## Requirements

- Potions v2.6.0 or later
- NeoVim with vim-plug installed
- Lua support in NeoVim

## Installation

### Via Potions Registry (Recommended)

This plugin is available in the [Potions Plugin Registry](https://github.com/Rynaro/potions-shelf). The Potions CLI will automatically discover and install plugins from the registry:

```bash
potions plugin install orchid-flask
```

### Via Potionfile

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
./install.sh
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

## Plugin Manifest

This plugin uses the new Potions plugin system with a YAML manifest format (`.potion` file). The manifest file `orchid-flask.potion` contains all plugin metadata including:

- Plugin name, version, and description
- Author and license information
- Repository and homepage links
- Tags for categorization
- Dependencies and platform support
- Installation scripts and hooks

The manifest format follows the [Potions Plugin Registry](https://github.com/Rynaro/potions-shelf) specification for compatibility and submission to the centralized registry.

## Registry Submission

This plugin is prepared for submission to the Potions Plugin Registry. The plugin includes:

- ✅ YAML manifest file (`orchid-flask.potion`)
- ✅ Potionfile for plugin definition
- ✅ Installation and lifecycle scripts
- ✅ Proper versioning and metadata

To submit this plugin to the registry, follow the guidelines in the [registry repository](https://github.com/Rynaro/potions-shelf/blob/main/CONTRIBUTING.md).

## Author

Rynaro (Henrique A. Lavezzo)
