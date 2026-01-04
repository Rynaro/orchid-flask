#!/bin/bash

# Orchid Flask Theme - Uninstallation Script

PLUGIN_NAME="orchid-flask"
PLUGIN_RELATIVE_FOLDER="$(dirname "$0")"

# Source utilities script
source "$PLUGIN_RELATIVE_FOLDER/utilities.sh"

THEME_REPO="Rynaro/alchemists-orchid.nvim"

# Function to prepare for uninstallation
prepare() {
  log "Preparing to uninstall plugin: $PLUGIN_NAME..."
}

# Function to remove theme configuration
remove_theme_config() {
  log "Theme configuration handling..."
  
  # Note: We don't remove the user's theme config file as they may have customizations
  # Just inform the user
  if [ -f "$THEME_CONFIG_FILE" ]; then
    log "User theme configuration preserved at: $THEME_CONFIG_FILE"
    log "Remove manually if no longer needed"
  fi
}

# Function to cleanup vim-plug reference
cleanup_vimplug() {
  log "Removing vim-plug entry from init.vim..."
  
  if check_theme_installed; then
    if remove_vimplug_entry "$THEME_REPO"; then
      log "vim-plug entry removed from init.vim"
      log "Run :PlugClean in NeoVim to remove the theme files"
    else
      log "Warning: Could not remove vim-plug entry. You may need to remove it manually:"
      log "  Remove the line: Plug '$THEME_REPO'"
    fi
  else
    log "vim-plug entry not found, nothing to remove"
  fi
}

# Function to cleanup theme loader
cleanup_theme_loader() {
  log "Removing theme loader from user.vim..."
  
  if check_theme_loader; then
    if remove_theme_loader; then
      log "Theme loader removed from user.vim"
    else
      log "Warning: Could not remove theme loader. You may need to remove it manually from user.vim"
    fi
  else
    log "Theme loader not found, nothing to remove"
  fi
}

# Function for post-uninstallation tasks
post_uninstall() {
  log "Plugin $PLUGIN_NAME uninstallation complete."
  log ""
  log "Final cleanup steps:"
  log "  1. Open NeoVim and run :PlugClean to remove the theme files"
  log "  2. Optionally remove theme configuration: $THEME_CONFIG_FILE"
  log ""
  log "All plugin-managed entries have been removed from your NeoVim configuration."
}

# Run uninstall pipeline
prepare
remove_theme_config
cleanup_theme_loader
cleanup_vimplug
post_uninstall
