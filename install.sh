#!/bin/bash

PLUGIN_NAME="orchid-flask"
PLUGIN_VERSION="0.1.0"
PLUGIN_RELATIVE_FOLDER="$(dirname "$0")"

# Source utilities script
source "$PLUGIN_RELATIVE_FOLDER/utilities.sh"

# Function to prepare installation
prepare() {
  log "Preparing Orchid Flask theme installation..."
}

# Function to install the theme
install_packages() {
  log "Installing Plugin: $PLUGIN_NAME..."
  safe_source "packages/theme.sh"
}

# Function to configure the theme
post_install() {
  log "Configuring Orchid Flask theme preferences..."
  setup_theme_config
}

# Run pipeline
prepare
install_packages
post_install
