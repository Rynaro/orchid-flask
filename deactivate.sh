#!/bin/bash

# Orchid Flask Theme - Deactivation Script

PLUGIN_NAME="orchid-flask"
PLUGIN_RELATIVE_FOLDER="$(dirname "$0")"

# Source utilities script
source "$PLUGIN_RELATIVE_FOLDER/utilities.sh"

# Function to deactivate the theme
deactivate() {
  log "Deactivating plugin: $PLUGIN_NAME..."
  
  # Remove theme loader from user.vim (but keep vim-plug entry)
  # This way the theme remains installed but won't be automatically loaded
  if check_theme_loader; then
    log "Removing theme loader from user.vim..."
    if remove_theme_loader; then
      log "Theme loader removed"
    else
      log "Warning: Could not remove theme loader. You may need to remove it manually."
    fi
  else
    log "Theme loader not found, already deactivated"
  fi
  
  # Note: vim-plug entry is preserved so theme remains installed
  # User can manually set a different colorscheme in their NeoVim config
  
  log "Theme deactivated"
  log "Your configuration file is preserved at: $THEME_CONFIG_FILE"
}

# Function for post-deactivation tasks
post_deactivate() {
  log "Plugin $PLUGIN_NAME has been deactivated."
  log ""
  log "The theme plugin remains installed via vim-plug but won't be automatically loaded."
  log ""
  log "To use a different colorscheme, add to your NeoVim config (e.g., user.vim):"
  log "  colorscheme <your-preferred-theme>"
  log ""
  log "To reactivate this theme, run: potions plugin activate orchid-flask"
  log "Or manually add the theme loader back to user.vim"
}

# Run deactivation pipeline
deactivate
post_deactivate
