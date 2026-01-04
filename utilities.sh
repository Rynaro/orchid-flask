#!/bin/bash

# Orchid Flask Theme - Utilities
# Plugin utilities following Potions plugin system v2.0.0

UTILITIES_VERSION="2.0.0"
PLUGIN_RELATIVE_FOLDER="${PLUGIN_RELATIVE_FOLDER:-$(dirname "$0")}"

# Environment
OS_TYPE="$(uname -s)"
POTIONS_HOME="${POTIONS_HOME:-$HOME/.potions}"
THEME_CONFIG_DIR="$POTIONS_HOME/nvim/lua/theme"
THEME_CONFIG_FILE="$THEME_CONFIG_DIR/orchid-flask.lua"

# Logging
log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] [orchid-flask] $*"
}

# Function to safely source a script if it exists
safe_source() {
  local file="$1"
  if [ -f "$PLUGIN_RELATIVE_FOLDER/$file" ]; then
    source "$PLUGIN_RELATIVE_FOLDER/$file"
  elif [ -f "$file" ]; then
    source "$file"
  fi
}

# Function to check if a command exists
command_exists() {
  command -v "$1" &> /dev/null
}

# Platform detection functions
is_macos() {
  [ "$OS_TYPE" = "Darwin" ]
}

is_linux() {
  [ "$OS_TYPE" = "Linux" ]
}

is_termux() {
  [ -n "$PREFIX" ] && [ -x "$PREFIX/bin/termux-info" ]
}

is_wsl() {
  grep -qi microsoft /proc/version 2>/dev/null
}

# Ensure directory exists
ensure_directory() {
  local dir="$1"
  if [ ! -d "$dir" ]; then
    mkdir -p "$dir"
    log "Created directory: $dir"
  fi
}

# Setup theme configuration
setup_theme_config() {
  ensure_directory "$THEME_CONFIG_DIR"

  # Only create if it doesn't exist (preserve user customizations)
  if [ ! -f "$THEME_CONFIG_FILE" ]; then
    log "Creating default theme configuration..."
    cp "$PLUGIN_RELATIVE_FOLDER/config/theme.lua" "$THEME_CONFIG_FILE"
    log "Theme configuration created at $THEME_CONFIG_FILE"
  else
    log "Theme configuration already exists, preserving user customizations"
  fi
}

# Remove theme configuration (for uninstall)
remove_theme_config() {
  if [ -f "$THEME_CONFIG_FILE" ]; then
    log "Theme configuration exists at: $THEME_CONFIG_FILE"
    log "Preserving user customizations - remove manually if desired"
  fi
}

# NeoVim configuration paths
NVIM_INIT_VIM="$POTIONS_HOME/nvim/init.vim"
NVIM_USER_VIM="$POTIONS_HOME/nvim/user.vim"
THEME_LOADER_MARKER="# orchid-flask theme loader"
THEME_REPO="${THEME_REPO:-Rynaro/alchemists-orchid.nvim}"

# Check if theme is already in init.vim
check_theme_installed() {
  local init_vim="$NVIM_INIT_VIM"
  if [ -f "$init_vim" ]; then
    grep -q "$THEME_REPO" "$init_vim"
    return $?
  fi
  return 1
}

# Check if vim-plug section exists in init.vim
ensure_vimplug_section() {
  local init_vim="$NVIM_INIT_VIM"
  
  if [ ! -f "$init_vim" ]; then
    log "Warning: init.vim not found at $init_vim"
    log "Potions should provide vim-plug setup. Creating basic structure..."
    ensure_directory "$(dirname "$init_vim")"
    cat > "$init_vim" << 'EOF'
" NeoVim configuration managed by Potions
" User customizations should go in user.vim

call plug#begin('~/.local/share/nvim/plugged')
" Plugins will be added here
call plug#end()
EOF
    log "Created basic init.vim with vim-plug structure"
    return 0
  fi
  
  # Check if vim-plug section exists
  if grep -q "call plug#begin" "$init_vim" && grep -q "call plug#end" "$init_vim"; then
    return 0
  else
    log "Warning: vim-plug section not found in init.vim"
    return 1
  fi
}

# Add vim-plug entry for the theme
add_vimplug_entry() {
  local init_vim="$NVIM_INIT_VIM"
  local theme_repo="$1"
  
  if [ -z "$theme_repo" ]; then
    theme_repo="Rynaro/alchemists-orchid.nvim"
  fi
  
  # Check if already exists
  if grep -q "$theme_repo" "$init_vim" 2>/dev/null; then
    log "vim-plug entry for $theme_repo already exists"
    return 0
  fi
  
  # Ensure vim-plug section exists
  if ! ensure_vimplug_section; then
    log "Error: Cannot add vim-plug entry - vim-plug section not found"
    return 1
  fi
  
  # Find the line with "call plug#end()" and insert before it
  if [ -f "$init_vim" ]; then
    # Use a temporary file for safe editing
    local temp_file=$(mktemp)
    local inserted=0
    
    while IFS= read -r line; do
      if [[ "$line" =~ "call plug#end" ]] && [ $inserted -eq 0 ]; then
        echo "  Plug '$theme_repo'"
        inserted=1
      fi
      echo "$line"
    done < "$init_vim" > "$temp_file"
    
    # If we didn't find plug#end, append to end of file
    if [ $inserted -eq 0 ]; then
      echo "  Plug '$theme_repo'" >> "$temp_file"
    fi
    
    mv "$temp_file" "$init_vim"
    log "Added vim-plug entry: Plug '$theme_repo'"
    return 0
  else
    log "Error: init.vim not found at $init_vim"
    return 1
  fi
}

# Remove vim-plug entry for the theme
remove_vimplug_entry() {
  local init_vim="$NVIM_INIT_VIM"
  local theme_repo="$1"
  
  if [ -z "$theme_repo" ]; then
    theme_repo="Rynaro/alchemists-orchid.nvim"
  fi
  
  if [ ! -f "$init_vim" ]; then
    log "init.vim not found, nothing to remove"
    return 0
  fi
  
  # Check if entry exists
  if ! grep -q "$theme_repo" "$init_vim" 2>/dev/null; then
    log "vim-plug entry for $theme_repo not found"
    return 0
  fi
  
  # Remove the line containing the theme repo
  local temp_file=$(mktemp)
  grep -v "$theme_repo" "$init_vim" > "$temp_file"
  mv "$temp_file" "$init_vim"
  log "Removed vim-plug entry: Plug '$theme_repo'"
  return 0
}

# Add theme loader to user.vim
add_theme_loader() {
  local user_vim="$NVIM_USER_VIM"
  
  # Check if loader already exists
  if [ -f "$user_vim" ] && grep -q "$THEME_LOADER_MARKER" "$user_vim" 2>/dev/null; then
    log "Theme loader already exists in user.vim"
    return 0
  fi
  
  # Ensure user.vim directory exists
  ensure_directory "$(dirname "$user_vim")"
  
  # Append theme loader to user.vim
  cat >> "$user_vim" << 'THEME_LOADER_EOF'

" orchid-flask theme loader
lua << LUA_EOF
local ok, theme_config = pcall(require, 'theme.orchid-flask')
if ok and theme_config.setup then
  theme_config.setup()
end
LUA_EOF
THEME_LOADER_EOF
  
  log "Added theme loader to user.vim"
  return 0
}

# Remove theme loader from user.vim
remove_theme_loader() {
  local user_vim="$NVIM_USER_VIM"
  
  if [ ! -f "$user_vim" ]; then
    log "user.vim not found, nothing to remove"
    return 0
  fi
  
  # Check if loader exists
  if ! grep -q "$THEME_LOADER_MARKER" "$user_vim" 2>/dev/null; then
    log "Theme loader not found in user.vim"
    return 0
  fi
  
  # Remove the loader block (marker line and next 6 lines including LUA_EOF)
  local temp_file=$(mktemp)
  local skip_lines=0
  local skip_count=0
  
  while IFS= read -r line; do
    if [[ "$line" =~ "$THEME_LOADER_MARKER" ]]; then
      skip_lines=1
      skip_count=0
      continue
    fi
    
    if [ $skip_lines -eq 1 ]; then
      skip_count=$((skip_count + 1))
      # Skip until we find the closing LUA_EOF or THEME_LOADER_EOF, or reach 7 lines
      if [[ "$line" =~ "^LUA_EOF$" ]] || [[ "$line" =~ "^THEME_LOADER_EOF$" ]] || [ $skip_count -ge 7 ]; then
        skip_lines=0
        skip_count=0
        # Don't include the closing delimiter
        if [[ "$line" =~ "^THEME_LOADER_EOF$" ]]; then
          continue
        fi
      else
        continue
      fi
    fi
    
    echo "$line"
  done < "$user_vim" > "$temp_file"
  
  mv "$temp_file" "$user_vim"
  log "Removed theme loader from user.vim"
  return 0
}

# Check if theme loader exists
check_theme_loader() {
  local user_vim="$NVIM_USER_VIM"
  
  if [ -f "$user_vim" ] && grep -q "$THEME_LOADER_MARKER" "$user_vim" 2>/dev/null; then
    return 0
  else
    return 1
  fi
}
