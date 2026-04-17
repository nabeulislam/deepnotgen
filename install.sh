#!/bin/bash

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Detect OS
OS="$(uname -s)"
case "$OS" in
    Linux*)     OS_TYPE="linux";;
    Darwin*)    OS_TYPE="macos";;
    MINGW*)     OS_TYPE="windows";;
    MSYS*)      OS_TYPE="windows";;
    *)          OS_TYPE="unknown";;
esac

ARCH="$(uname -m)"
case "$ARCH" in
    x86_64)     ARCH_TYPE="x86_64";;
    arm64|aarch64) ARCH_TYPE="arm64";;
    *)          ARCH_TYPE="unknown";;
esac

print_info "Detected OS: $OS_TYPE ($ARCH_TYPE)"

# Check if commands exist
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Install Node.js
install_nodejs() {
    if command_exists node; then
        NODE_VERSION=$(node --version)
        print_success "Node.js already installed: $NODE_VERSION"
        return 0
    fi

    print_info "Installing Node.js..."

    case "$OS_TYPE" in
        linux)
            if command_exists apt-get; then
                sudo apt-get update
                sudo apt-get install -y nodejs npm
            elif command_exists yum; then
                sudo yum install -y nodejs npm
            elif command_exists pacman; then
                sudo pacman -S --noconfirm nodejs npm
            elif command_exists brew; then
                brew install node
            else
                print_error "Could not determine package manager. Please install Node.js manually."
                exit 1
            fi
            ;;
        macos)
            if command_exists brew; then
                brew install node
            else
                print_warning "Homebrew not found. Please install Node.js from https://nodejs.org/"
                exit 1
            fi
            ;;
        windows)
            print_error "Windows detected. Please install Node.js manually from https://nodejs.org/"
            exit 1
            ;;
        *)
            print_error "Unsupported OS: $OS_TYPE"
            exit 1
            ;;
    esac

    print_success "Node.js installed: $(node --version)"
}

# Install Flutter
install_flutter() {
    if command_exists flutter; then
        FLUTTER_VERSION=$(flutter --version | head -n1)
        print_success "Flutter already installed: $FLUTTER_VERSION"
        return 0
    fi

    print_info "Installing Flutter..."

    FLUTTER_DIR="$HOME/flutter"

    case "$OS_TYPE" in
        linux)
            # Install dependencies
            if command_exists apt-get; then
                sudo apt-get update
                sudo apt-get install -y git curl unzip xz-utils
            elif command_exists yum; then
                sudo yum install -y git curl unzip xz
            elif command_exists pacman; then
                sudo pacman -S --noconfirm git curl unzip xz
            fi
            ;;
        macos)
            # Install dependencies
            if command_exists brew; then
                brew install git curl unzip xz
            fi
            ;;
    esac

    # Download and install Flutter
    if [ ! -d "$FLUTTER_DIR" ]; then
        print_info "Downloading Flutter SDK..."
        git clone https://github.com/flutter/flutter.git "$FLUTTER_DIR" --depth 1
        
        # Run flutter doctor to complete setup
        "$FLUTTER_DIR/bin/flutter" --version
        
        # Add Flutter to PATH if not already there
        if ! grep -q "$FLUTTER_DIR/bin" ~/.bashrc 2>/dev/null && ! grep -q "$FLUTTER_DIR/bin" ~/.zshrc 2>/dev/null; then
            print_info "Adding Flutter to PATH..."
            
            if [ -f ~/.bashrc ]; then
                echo "export PATH=\"$FLUTTER_DIR/bin:\$PATH\"" >> ~/.bashrc
            fi
            
            if [ -f ~/.zshrc ]; then
                echo "export PATH=\"$FLUTTER_DIR/bin:\$PATH\"" >> ~/.zshrc
            fi
            
            export PATH="$FLUTTER_DIR/bin:$PATH"
        fi
        
        print_success "Flutter installed at: $FLUTTER_DIR"
    else
        print_success "Flutter already installed at: $FLUTTER_DIR"
    fi
}

# Install Python dependencies
install_python_deps() {
    print_info "Installing Python dependencies..."
    
    if command_exists python3; then
        python3 -m pip install --user websockets
        print_success "Python dependencies installed"
    else
        print_error "Python3 not found. Please install Python3."
        exit 1
    fi
}

# Main installation flow
main() {
    print_info "Starting setup for deepnotgen worker..."
    echo ""
    
    install_nodejs
    echo ""
    
    install_flutter
    echo ""
    
    install_python_deps
    echo ""
    
    # Verify installations
    print_info "Verifying installations..."
    echo ""
    
    if command_exists node; then
        print_success "Node.js: $(node --version)"
    else
        print_error "Node.js verification failed"
    fi
    
    if command_exists npm; then
        print_success "npm: $(npm --version)"
    else
        print_error "npm verification failed"
    fi
    
    if command_exists flutter; then
        FLUTTER_VERSION=$(flutter --version | head -n1)
        print_success "Flutter: $FLUTTER_VERSION"
    else
        print_error "Flutter verification failed"
    fi
    
    if command_exists python3; then
        print_success "Python: $(python3 --version)"
    else
        print_error "Python verification failed"
    fi
    
    echo ""
    print_success "Setup complete! You can now run: python3 worker.py"
}

main "$@"
