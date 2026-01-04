#!/bin/bash

# Orchid Flask Theme Package
# Handles theme registration and vim-plug integration

THEME_REPO="Rynaro/alchemists-orchid.nvim"
THEME_NAME="orchid-flask"

# Check if theme is already in init.vim
check_theme_installed() {
  local init_vim="$NVIM_INIT_VIM"
  if [ -f "$init_vim" ]; then
    grep -q "$THEME_REPO" "$init_vim"
    return $?
  fi
  return 1
}

# Register theme in vim-plug (if not already registered)
register_theme_plugin() {
  log "Registering theme plugin in vim-plug..."
  
  if check_theme_installed; then
    log "Theme plugin already registered in vim-plug"
  else
    # Add vim-plug entry
    if add_vimplug_entry "$THEME_REPO"; then
      log "Successfully added vim-plug entry for $THEME_REPO"
      log "Run :PlugInstall in NeoVim to download the theme"
    else
      log "Warning: Could not add vim-plug entry. You may need to add it manually:"
      log "  Plug '$THEME_REPO'"
      return 1
    fi
  fi
  
  return 0
}

# Update colorscheme configuration to use theme config
configure_colorscheme() {
  log "Configuring theme colorscheme..."
  
  # Ensure theme configuration file exists
  setup_theme_config
  
  # Add theme loader to user.vim
  if add_theme_loader; then
    log "Theme loader added to user.vim"
    log "Theme will be automatically applied when NeoVim starts"
  else
    log "Warning: Could not add theme loader to user.vim"
    log "You may need to manually add theme loading code"
  fi
  
  log "Customize theme in: $THEME_CONFIG_FILE"
}

# Main installation
register_theme_plugin
configure_colorscheme
