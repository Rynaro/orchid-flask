#!/bin/bash

# Orchid Flask Theme - Activation Script

PLUGIN_NAME="orchid-flask"
PLUGIN_RELATIVE_FOLDER="$(dirname "$0")"

# Source utilities script
source "$PLUGIN_RELATIVE_FOLDER/utilities.sh"

THEME_REPO="Rynaro/alchemists-orchid.nvim"

# Function to activate the theme
activate() {
  log "Activating plugin: $PLUGIN_NAME..."
  
  # Ensure theme config exists
  setup_theme_config
  
  # Verify vim-plug entry exists
  if ! check_theme_installed; then
    log "vim-plug entry not found, adding it..."
    if ! add_vimplug_entry "$THEME_REPO"; then
      log "Warning: Could not add vim-plug entry. Manual intervention may be required."
    fi
  else
    log "vim-plug entry verified"
  fi
  
  # Ensure theme loader exists
  if ! check_theme_loader; then
    log "Theme loader not found, adding it..."
    if ! add_theme_loader; then
      log "Warning: Could not add theme loader. Manual intervention may be required."
    fi
  else
    log "Theme loader verified"
  fi
  
  log "Theme is now active"
  log "The colorscheme will be applied when NeoVim starts"
}

# Function for post-activation tasks
post_activate() {
  log "Plugin $PLUGIN_NAME has been activated."
  log ""
  log "Next steps:"
  log "  1. Open NeoVim and run :PlugInstall to download the theme (if not already installed)"
  log "  2. Restart NeoVim to see the theme applied"
  log "  3. Customize your theme in:"
  log "     $THEME_CONFIG_FILE"
}

# Run activation pipeline
activate
post_activate
