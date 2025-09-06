#!/bin/bash
# GLINRDOCK Universal Installer
# Detects system and installs appropriate package

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Detect system
detect_system() {
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        if command -v apt-get >/dev/null 2>&1; then
            SYSTEM="debian"
        elif command -v yum >/dev/null 2>&1; then
            SYSTEM="redhat"
        elif command -v pacman >/dev/null 2>&1; then
            SYSTEM="arch"
        else
            SYSTEM="linux"
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        SYSTEM="macos"
    else
        SYSTEM="unknown"
    fi
    
    # Detect architecture
    ARCH=$(uname -m)
    case $ARCH in
        x86_64) ARCH="amd64" ;;
        aarch64|arm64) ARCH="arm64" ;;
        *) log_error "Unsupported architecture: $ARCH"; exit 1 ;;
    esac
}

# Install based on system
install_glinrdock() {
    case $SYSTEM in
        "macos")
            if command -v brew >/dev/null 2>&1; then
                log_info "Installing via Homebrew..."
                brew tap gdsks/glinrdock
                brew install glinrdock
            else
                install_binary
            fi
            ;;
        "debian")
            if command -v snap >/dev/null 2>&1; then
                log_info "Installing via Snap..."
                sudo snap install glinrdock
                sudo snap connect glinrdock:docker
            else
                install_binary
            fi
            ;;
        *)
            install_binary
            ;;
    esac
}

# Binary installation fallback
install_binary() {
    VERSION="0.1.0-beta"
    OS=$(echo $OSTYPE | cut -d'-' -f1)
    
    if [[ "$SYSTEM" == "macos" ]]; then
        OS="darwin"
    else
        OS="linux"
    fi
    
    PACKAGE="glinrdock-$VERSION-$OS-$ARCH"
    URL="https://github.com/gdsks/glinrdock/releases/download/v$VERSION/$PACKAGE.tar.gz"
    
    log_info "Downloading GLINRDOCK $VERSION for $OS-$ARCH..."
    
    curl -sSL "$URL" | tar -xz
    cd "$PACKAGE"
    
    if [[ -f "install.sh" ]]; then
        sudo ./install.sh
    else
        log_error "Installation script not found in package"
        exit 1
    fi
}

# Main installation
echo -e "${BLUE}"
cat << 'BANNER'
 _____ _      _____ _   _ _____  _____   ___   _____ _  __
|  __ | |    |_   _| \ | |  __ \|  __ \ / _ \ /  ___| |/ /
| |  \| |      | | |  \| | |  \/| |  \// /_\ \\ `--.| ' / 
| | __| |      | | | . ` | | __ | | __ |  _  | `--. |  <  
| |_\ | |___  _| |_| |\  | |_\ \| |_\ \| | | |/\__/ | . \ 
 \____\_____/ \____\_| \_/\____/ \____/\_| |_|\____/|_|\_\

        Universal Installer
BANNER
echo -e "${NC}"

log_info "Detecting system..."
detect_system
log_info "Detected: $SYSTEM ($ARCH)"

log_info "Installing GLINRDOCK..."
install_glinrdock

log_info "✅ GLINRDOCK installed successfully!"
log_info "Start with: sudo systemctl start glinrdock"
log_info "Web UI: http://localhost:8080"
