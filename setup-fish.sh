#!/bin/bash
set -e

FISH_CONFIG="$HOME/.config/fish/config.fish"

# Detect the Linux distribution
detect_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        DISTRO=$ID
    elif [ -f /etc/redhat-release ]; then
        DISTRO="rhel"
    elif [ -f /etc/arch-release ]; then
        DISTRO="arch"
    else
        DISTRO="unknown"
    fi
    echo "Detected distribution: $DISTRO"
}

# Backup existing config.fish
backup_config_fish() {
    if [ -f "$FISH_CONFIG" ]; then
        cp "$FISH_CONFIG" "$FISH_CONFIG.backup.$(date +%Y%m%d%H%M%S)"
        echo "Backup of config.fish created."
    fi
}

# Install required packages based on distro
install_packages() {
    echo "Installing dependencies..."
    case "$DISTRO" in
        ubuntu|debian|linuxmint|pop|elementary|zorin)
            sudo apt-get update -y
            sudo apt-get install -y fish git curl fzf nodejs npm || true
            ;;
        fedora|rhel|centos|rocky|almalinux)
            sudo dnf install -y fish git curl fzf nodejs npm || sudo yum install -y fish git curl fzf nodejs npm || true
            ;;
        arch|manjaro|endeavouros|garuda)
            sudo pacman -Sy --noconfirm --needed fish git curl fzf nodejs npm || true
            ;;
        opensuse*|sles)
            sudo zypper install -y fish git curl fzf nodejs npm || true
            ;;
        gentoo)
            sudo emerge -av app-shells/fish dev-vcs/git net-misc/curl app-shells/fzf net-libs/nodejs || true
            ;;
        void)
            sudo xbps-install -Sy fish git curl fzf nodejs || true
            ;;
        alpine)
            sudo apk add fish git curl fzf nodejs npm || true
            ;;
        *)
            echo "Warning: Unsupported distribution. Install fish, git, curl, fzf, nodejs, npm manually."
            ;;
    esac
}

# Install Fisher plugin manager
install_fisher() {
    if [ ! -f "$HOME/.config/fish/functions/fisher.fish" ]; then
        echo "Installing Fisher..."
        curl -sL https://git.io/fisher | fish
    else
        echo "Fisher already installed. Updating..."
        fish -c "fisher update" || true
    fi
}

# Install Fish plugins
install_plugins() {
    echo "Installing/updating Fish plugins..."
    PLUGINS=(
        "jorgebucaran/fish-nvm"
        "jethrokuan/fzf"
        "jethrokuan/z"
        "PatrickF1/fzf.fish"
        "IlanCosman/tide@v5"
        "jethrokuan/fish-autosuggestions"
        "jethrokuan/fish-vi-mode"
        "ilancosman/fish-spotify"
    )
    
    for plugin in "${PLUGINS[@]}"; do
        fish -c "fisher install $plugin" || true
    done
}

# Setup default config and Tide prompt
setup_config_fish() {
    mkdir -p "$(dirname "$FISH_CONFIG")"
    if [ ! -f "$FISH_CONFIG" ]; then
        echo "# Fish shell configuration" > "$FISH_CONFIG"
    fi

    if ! grep -q "tide" "$FISH_CONFIG"; then
        echo "Configuring Tide prompt..."
        fish -c "tide configure" || true
    fi
}

# Set default shell to Fish
set_default_shell() {
    local shell_path
    shell_path=$(command -v fish)

    if [ "$SHELL" != "$shell_path" ]; then
        echo "Setting Fish as default shell..."
        if sudo -n true 2>/dev/null; then
            if ! grep -q "$shell_path" /etc/shells; then
                echo "$shell_path" | sudo tee -a /etc/shells > /dev/null
            fi
            sudo usermod --shell "$shell_path" "$USER" 2>/dev/null || \
            sudo chsh -s "$shell_path" "$USER" 2>/dev/null || \
            chsh -s "$shell_path" || true
        else
            echo "No sudo access. Run 'chsh -s $shell_path' manually if needed."
        fi
    fi
}

# Main function
install_or_update_fish() {
    echo "=== Fish Shell + Plugins Setup ==="
    detect_distro
    install_packages
    backup_config_fish
    install_fisher
    install_plugins
    setup_config_fish
    set_default_shell
    echo ""
    echo "=== Installation Complete! ==="
    echo "Log out/in or run: exec fish"
    echo ""

    read -p "Launch Fish now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        exec fish
    fi
}

# Run script
install_or_update_fish